import json, sys
data = json.load(sys.stdin)
if 'data' in data and 'result' in data['data']:
    for result in data['data']['result']:
        job = result['metric'].get('job', 'unknown')
        value = result['value'][1]
        status = 'OK' if value == '1' else 'ERROR'
        print(f'{status} {job}: {value}')
else:
    print('Nenhuma metrica encontrada')