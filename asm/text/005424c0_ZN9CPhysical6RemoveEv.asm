.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _EntryInfoNodePool__release:near
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN7CEntity6RemoveEv:near
public _ZN9CPhysical6RemoveEv
public loc_5424d1
public loc_5424e0
public loc_5424ee
public loc_5424fb
public loc_542508
public loc_54252a
public loc_542536
public loc_542542
public loc_542550
.text segment byte public use32 'CODE'
_ZN9CPhysical6RemoveEv:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 01Ch]
test ah, 1
je short loc_5424d1
pop edi
jmp near ptr _ZN7CEntity6RemoveEv
loc_5424d1:
push esi
mov esi, dword ptr [edi + 0B0h]
test esi, esi
je short loc_542550
push ebx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5424e0:
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
cmp dword ptr [ecx], eax
jne short loc_5424ee
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx], edx
loc_5424ee:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_5424fb
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_5424fb:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_542508
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
loc_542508:
push eax
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
mov edx, dword ptr [edi + 0B0h]
mov ecx, esi
lea eax, [esi + 010h]
mov esi, dword ptr [eax]
add esp, 4
cmp edx, ecx
jne short loc_54252a
mov edx, esi
mov dword ptr [edi + 0B0h], edx
loc_54252a:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_542536
mov ebx, dword ptr [eax]
mov dword ptr [edx + 010h], ebx
loc_542536:
mov eax, dword ptr [eax]
test eax, eax
je short loc_542542
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 0Ch], edx
loc_542542:
push ecx
call near ptr _EntryInfoNodePool__release
add esp, 4
test esi, esi
jne short loc_5424e0
pop ebx
loc_542550:
pop esi
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
