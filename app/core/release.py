import os
import socket

from django.http import JsonResponse
from django.views.decorators.http import require_GET


@require_GET
def health(request):
    return JsonResponse({'status': 'ok'})


@require_GET
def version(request):
    payload = {'version': os.environ.get('APP_VERSION', 'dev'), 'pod': socket.gethostname()}
    if os.environ.get('DEMO_FAIL') == '1':
        payload['error'] = 'fallo simulado'
        return JsonResponse(payload, status=500)
    return JsonResponse(payload)