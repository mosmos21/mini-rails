# frozen_string_literal: true

require "forwardable"

module MiniRails
  class Model
    extend SingleForwardable

    def_delegators :all, :find, :where, :count, :first, :each, :map

    def self.table_name
      name.underscore.pluralize
    end

    def self.connection
      return Model.connection unless equal?(Model)

      @connection ||= ConnectionAdapters::PStoreAdapter.new(
        File.join(MiniRails.application.class.root, "storage", "database.pstore")
      )
    end

    def self.columns
      @columns ||= connection.columns(table_name)
    end

    def self.define_attribute_methods
      return if @attribute_methods_generated

      columns.each do |column|
        define_method(column.name) do
          @attributes[column.name]
        end

        define_method("#{column.name}=") do |value|
          @attributes[column.name] = column.cast(value)
        end

        if column.type == :boolean
          define_method("#{column.name}?") do
            !!@attributes[column.name]
          end
        end
      end

      @attribute_methods_generated = true
    end

    def self.reflections
      @reflections ||= {}
    end

    def self.has_many(name)
      reflection = Reflection::HasManyReflection.new(name, self)
      reflections[name] = reflection

      define_method(name) do
        reflection.klass.where(reflection.foreign_key => id)
      end
    end

    def self.all
      Relation.new(self)
    end

    def self.create(attributes = {})
      new(attributes).tap(&:save)
    end

    def self.instantiate(attributes)
      allocate.init_with_attributes(attributes)
    end

    def initialize(attributes = {})
      init_with_attributes(attributes, true)
    end

    def init_with_attributes(attributes = {}, new_record = false)
      self.class.define_attribute_methods

      @new_record = new_record
      @attributes = self.class.columns.to_h { [it.name, nil] }
      assign_attributes(attributes)

      self
    end

    def assign_attributes(attributes)
      attributes.each do |name, value|
        unless respond_to?("#{name}=")
          raise UnknownAttributeError, "unknown attribute '#{name}' for #{self.class.name}"
        end

        public_send("#{name}=", value)
      end
    end

    def attributes
      self.class.columns.to_h { [it.name.to_sym, public_send(it.name)] }
    end

    def new_record?
      @new_record
    end

    def save
      create_or_update
    end

    private

    def create_or_update
      new_record? ? _create_record : _update_record
    end

    def _create_record
      statement = Arel::Nodes::InsertStatement.new(self.class.table_name, attributes)
      self.id = self.class.connection.insert(statement)
      @new_record = false

      true
    end

    def _update_record
      statement = Arel::Nodes::UpdateStatement.new(
        self.class.table_name,
        attributes,
        [Arel::Nodes::Equality.new(left: :id, right: id)]
      )

      self.class.connection.update(statement) == 1
    end
  end
end
