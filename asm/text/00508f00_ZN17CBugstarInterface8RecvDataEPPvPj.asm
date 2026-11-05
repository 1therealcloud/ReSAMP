.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public _ZN17CBugstarInterface8RecvDataEPPvPj
public loc_508f82
public loc_508f84
.text segment byte public use32 'CODE'
_ZN17CBugstarInterface8RecvDataEPPvPj:
push ecx
push esi
push 4
mov esi, ecx
mov ecx, dword ptr [esi + 4]
lea edx, [esp + 8]
push edx
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 010h]
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_508f84
push ebx
push edi
push eax
call near ptr _Znwj
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [edi], eax
mov eax, dword ptr [esp + 010h]
add esp, 4
push eax
mov dword ptr [ebx], eax
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
push edi
push eax
call dword ptr [edx + 010h]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [ecx]
push 4
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
call dword ptr [edx + 010h]
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_508f82
mov ecx, dword ptr [edi]
push ecx
call near ptr _ZdlPv
mov dword ptr [edi], 0
add esp, 4
mov dword ptr [ebx], 0
loc_508f82:
pop edi
pop ebx
loc_508f84:
pop esi
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
