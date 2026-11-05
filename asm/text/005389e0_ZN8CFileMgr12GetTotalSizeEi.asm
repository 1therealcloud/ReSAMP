.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwOsGetFileInterface:near
public _ZN8CFileMgr12GetTotalSizeEi
.text segment byte public use32 'CODE'
_ZN8CFileMgr12GetTotalSizeEi:
push ebx
push esi
push edi
call near ptr _RwOsGetFileInterface
mov esi, dword ptr [esp + 010h]
push esi
call dword ptr [eax + 028h]
mov edi, eax
call near ptr _RwOsGetFileInterface
push 2
push 0
push esi
call dword ptr [eax + 020h]
call near ptr _RwOsGetFileInterface
push esi
call dword ptr [eax + 028h]
mov ebx, eax
call near ptr _RwOsGetFileInterface
push 0
push edi
push esi
call dword ptr [eax + 020h]
add esp, 020h
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h
.text ends
end
