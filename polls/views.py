from django.http import HttpResponse
from django.shortcuts import render


# Create your views here.
def home(request):
    return HttpResponse("Django is working 🚀")


def index(request):
    return HttpResponse("Hello, world. You're at the polls index.")
