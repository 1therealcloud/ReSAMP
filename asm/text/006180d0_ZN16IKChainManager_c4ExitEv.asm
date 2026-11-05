.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
extern _ZdaPv:near
extern dummy_617470:near
extern g_boneNodeMan:byte
public _ZN16IKChainManager_c4ExitEv
public loc_6180e3
public loc_6180f0
public loc_618109
public loc_618124
.text segment byte public use32 'CODE'
_ZN16IKChainManager_c4ExitEv:
push ebx
push ebp
mov ebx, ecx
lea ebp, [ebx + 0B00h]
push esi
mov esi, dword ptr [ebp]
test esi, esi
je short loc_618124
push edi
loc_6180e3:
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
test eax, eax
jle short loc_618109
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6180f0:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
push ecx
mov ecx, offset g_boneNodeMan
call near ptr dummy_617470
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_6180f0
loc_618109:
mov edx, dword ptr [esi + 010h]
push edx
call near ptr _ZdaPv
mov dword ptr [esi + 010h], 0
mov esi, dword ptr [esi + 4]
add esp, 4
test esi, esi
jne short loc_6180e3
pop edi
loc_618124:
mov ecx, ebp
call near ptr _ZN6List_c9RemoveAllEv
pop esi
pop ebp
lea ecx, [ebx + 0B0Ch]
pop ebx
jmp near ptr _ZN6List_c9RemoveAllEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
