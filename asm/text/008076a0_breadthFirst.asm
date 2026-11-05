.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _breadthFirst
public loc_8076d7
.text segment byte public use32 'CODE'
_breadthFirst:
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je short loc_8076d7
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
mov dword ptr [eax], edi
mov eax, dword ptr [esi]
add eax, 4
mov dword ptr [esi], eax
mov ecx, dword ptr [edi + 09Ch]
push ecx
push esi
call near ptr _breadthFirst
mov edx, dword ptr [edi + 098h]
push edx
push esi
call near ptr _breadthFirst
add esp, 010h
pop esi
loc_8076d7:
mov eax, 1
pop edi
ret
db 090h,090h
.text ends
end
