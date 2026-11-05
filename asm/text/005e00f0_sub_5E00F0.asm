.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19RequestSpecialModelEiPKci:near
extern _ZN6CWorld6RemoveEP7CEntity:near
public _sub_5E00F0
public loc_5e010c
public loc_5e010e
.text segment byte public use32 'CODE'
_sub_5E00F0:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
movsx edi, word ptr [esi + 022h]
call dword ptr [eax + 020h]
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e010c
cmp eax, 1
jne short loc_5e010e
loc_5e010c:
xor edi, edi
loc_5e010e:
mov ecx, dword ptr [esp + 0Ch]
push 0Ch
push ecx
push edi
call near ptr _ZN10CStreaming19RequestSpecialModelEiPKci
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 010h
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
