class Handler
  def handle(event)
    raise NotImplementedError, "Subclasses must implement handle"
  end
end