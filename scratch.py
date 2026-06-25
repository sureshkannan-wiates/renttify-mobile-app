import json

file_path = r'd:\flutter\Renttify\renttify\assets\json\listings.json'
with open(file_path, 'r', encoding='utf-8') as f:
    data = json.load(f)

trending_base = [x for x in data['listings'] if 'home_trending' in x['categories']][0]
featured_base = [x for x in data['listings'] if 'home_featured' in x['categories']][0]

for i in range(3, 7):
    new_t = dict(trending_base)
    new_t['id'] = f'{new_t["id"]}_{i}'
    data['listings'].append(new_t)

    new_f = dict(featured_base)
    new_f['id'] = f'{new_f["id"]}_{i}'
    data['listings'].append(new_f)

with open(file_path, 'w', encoding='utf-8') as f:
    json.dump(data, f, indent=2)
