.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CBugstarInterface8SendDataEPvj
.text segment byte public use32 'CODE'
_ZN17CBugstarInterface8SendDataEPvj:
push ecx
push esi
push 4
mov esi, ecx
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
lea edx, [esp + 014h]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
call dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
call dword ptr [eax + 0Ch]
mov ecx, dword ptr [esi + 4]
push 4
lea edx, [esp + 8]
push edx
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 0Ch]
pop esi
pop ecx
ret 8
db 090h,090h,090h
.text ends
end
