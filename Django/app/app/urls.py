from django.http import JsonResponse
from django.urls import path


def healthz(request):
    return JsonResponse({"status": "ok", "service": "django-app"})


urlpatterns = [
    path("health/", healthz, name="healthz"),
    path("healthz/", healthz, name="healthz-k8s"),
]