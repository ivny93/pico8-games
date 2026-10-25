boundaries_class = {
    new = function(min_, max_)
        boundaries = {
            min=min_,
            max=max_
        }
        function boundaries:limit(value)
            return max(min(value, self.max), self.min)
        end 
        return boundaries
    end
}