.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z12RwFrameCountP7RwFrame
public loc_7f0e15
public loc_7f0e2a
.text segment byte public use32 'CODE'
_Z12RwFrameCountP7RwFrame:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, 1
mov esi, dword ptr [eax + 098h]
test esi, esi
je short loc_7f0e2a
loc_7f0e15:
push esi
call near ptr _Z12RwFrameCountP7RwFrame
mov esi, dword ptr [esi + 09Ch]
add esp, 4
add edi, eax
test esi, esi
jne short loc_7f0e15
loc_7f0e2a:
mov eax, edi
pop edi
pop esi
ret
db 090h
.text ends
end
