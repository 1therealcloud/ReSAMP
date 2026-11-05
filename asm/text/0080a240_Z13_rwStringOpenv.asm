.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _StrChr:near
extern _StrICmp:near
extern _StrLwr:near
extern _StrRChr:near
extern _StrUpr:near
extern _strcat:near
extern _strcmp:near
extern _strcpy_0:near
extern _strlen:near
extern _strncat:near
extern _strtok:near
extern _vsprintf:near
extern sprintf:near
extern sscanf:near
extern strncmp:near
extern strncpy:near
extern strstr:near
public _Z13_rwStringOpenv
.text segment byte public use32 'CODE'
_Z13_rwStringOpenv:
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0F0h], offset sprintf
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0F4h], offset _vsprintf
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0F8h], offset _strcpy_0
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0FCh], offset strncpy
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0100h], offset _strcat
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0104h], offset _strncat
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0108h], offset _StrRChr
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 010Ch], offset _StrChr
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0110h], offset strstr
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0114h], offset _strcmp
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0118h], offset strncmp
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 011Ch], offset _StrICmp
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0120h], offset _strlen
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0124h], offset _StrUpr
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0128h], offset _StrLwr
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 012Ch], offset _strtok
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, 1
mov dword ptr [ecx + 0130h], offset sscanf
ret
.text ends
end
