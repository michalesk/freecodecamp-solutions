categories_sum = 0
class Category:
    def __init__(self, name):
        self.name = name
        self.ledger = []
        self.withdrawals = [] #for create_spend_chart

    def deposit(self, amount, description=''):
        self.ledger.append({'amount': amount, 'description': description})

    def withdraw(self, amount, description=''):
        if self.check_funds(amount):         
            self.ledger.append({'amount': -amount, 'description': description})
            self.withdrawals.append(-amount) #for create_spend_chart
            return True
        else:
            return False
    
    def get_balance(self):
        balance = 0
        for element in self.ledger:
	        balance += element['amount']
        return balance

    def check_funds(self, amount):
        if amount > self.get_balance():
            return False
        else:
            return True

    def transfer(self, amount, category_name):
        if self.check_funds(amount):
            self.withdraw(amount,f"Transfer to {category_name.name}")
            category_name.deposit(amount, f"Transfer from {self.name}")
            return True
        else:
            return False

    def __str__(self):
        asterisk_line = '*' * int((30 - len(self.name)) / 2)
        the_title = self.name
        title_line = asterisk_line + the_title + asterisk_line
        for element in self.ledger:
            description = element['description'][:23]
            amount = '{:.2f}'.format(element['amount'])
            spacing = ' '
            spacing *= 30 - len(amount) - len(description)
            ledger_line = f"{description}{spacing}{amount}"
            total = f'Total: {self.get_balance()}'
            title_line += '\n' + ledger_line
        title_line += '\n' + total
        return title_line

def create_spend_chart(categories):
    chart_title = ['Percentage spent by category\n']
    num_of_cat = 0 #number of categories
    percentages = [] #chart grid
    cat_percentages =[] #list of percents for every category
    categories_sum = 0 #sum of withdrawals from all categories
    chart = '' #for printing chart as a string
    names = [] # categories names to print vertically

    for category in categories:
        num_of_cat += 1
        total_num_cat = num_of_cat
        category.cat_num = 1 * num_of_cat #ordinal number of a category
        category.category_sum = sum(category.withdrawals) #sum of withdrawals from each category
        categories_sum += category.category_sum
        name_len = len(category.name)
        category.name_index = 5 + (3 * (num_of_cat - 1)) #index on the x-axis

    #calculate percentage of withdrawals for each category
    for category in categories:
        category.percent = (category.category_sum * 100) // categories_sum
        cat_percentages.append(category.percent)

    #create y-axis
    for percentage in range(100, -1, -10):
        space = 3 - len(str(percentage))
        spacing = ' '
        spacing *= space
        grid = '   '
        grid *= num_of_cat
        percentage = str(percentage)
        percentage += '| ' + grid  +'\n'
        percentages += spacing + percentage #create a row for each percentage

    #check the maximum lenght of the category name
    max_name_len = max(len(category.name) for category in categories)

    #create rows for each letter from the longest category name
    for a in range(max_name_len):
        name_row = '    ' + grid + ' ' +'\n'
        names += name_row

    #create percentage bars for each category
    for i in cat_percentages:
        i_index = i // 10
        i_index = int(i_index)
        num_of_cat -= 1
        percentages_index = 4 + (3 * num_of_cat)
        for j in range(i_index + 1):
            j_index = (3 + (3 * total_num_cat) + 3) * j
            percentages[-percentages_index - j_index] = 'o'

    #create horizontal line below the bars
    for category in categories:
        letter_index = 0
        x_axis = [' ' * 4, '-']
        x_axis += '---' * total_num_cat
        for letter in category.name:
            letter_index += 1
            row_index = (5 + (3 * total_num_cat) + 1) * (letter_index - 1)
            names[category.name_index + row_index] = f"{letter}"
    names.pop() # remove new line character at the end

    #sum all lists into final list to create spend chart
    chart_title += percentages + x_axis + ['\n'] + names

    #convert final list into a string
    for element in chart_title: 
        chart_element = f"{element}"
        chart += chart_element

    return chart

#sample data  
food = Category('Food')
food.deposit(1000)
food.withdraw(30.15, 'groceries')
food.withdraw(15.89, 'restaurant and more food for dessert')
clothing = Category('Clothing')
clothing.deposit(1000)
clothing.withdraw(10, 'a')
clothing.withdraw(15, 'a')
clothing.withdraw(100, 'a')
food.transfer(50, clothing)
testing = Category('Testing')
testing.deposit(1000)
testing.withdraw(100, 'a')
testing1 = Category('Testing1')
testing1.deposit(1000)
testing1.withdraw(100, 'a')
testing2 = Category('Testing2')
testing2.deposit(1000)
testing2.withdraw(100, 'a')

#test
print(food, '\n\n') #new lines for better readability
print(create_spend_chart([food, clothing, testing, testing1, testing2]))