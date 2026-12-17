class HashTable:
    def __init__(self):
        self.collection = {}
    
    def hash(self, string):
        ascii_sum = 0
        for letter in string:
            ascii_sum += ord(letter)
        return ascii_sum
        
    def add(self, key, value):
        if self.hash(key) not in self.collection:
            self.collection[self.hash(key)] = {}
        self.collection[self.hash(key)][key] = value        

    def remove(self, key):
        if self.hash(key) in self.collection:
            if key in self.collection[self.hash(key)]:
                self.collection[self.hash(key)].pop(key, '')

    def lookup(self, key):
        if self.hash(key) in self.collection:
            if key in self.collection[self.hash(key)]:
                return self.collection[self.hash(key)][key]
        else:
            return None