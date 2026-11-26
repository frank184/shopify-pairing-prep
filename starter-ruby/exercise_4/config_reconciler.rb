def plan_changes(desired, actual, allow_delete: false)
  diffs = []

  update = desired.keys & actual.keys
  update.each do |name|
    if actual[name] != desired[name] 
      diffs << { action: :update, name: name, config: desired[name] }
    end
  end
  
  create = desired.keys - actual.keys
  create.each do |name|
    diffs << { action: :create, name: name, config: desired[name] }
  end

  delete = actual.keys - desired.keys
  delete.each do |name|
     if allow_delete
       diffs << { action: :delete, name: name }
     else
       diffs << { action: :blocked_delete, name: name }
     end
  end

  diffs.sort_by { |diff| diff[:name] }
end