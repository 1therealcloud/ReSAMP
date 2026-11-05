.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern dummy_645FA0:near
public CTaskSimpleCarOpenDoorFromOutside__m18
public loc_64ad19
public loc_64ad51
public loc_64ad79
public loc_64ad80
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenDoorFromOutside__m18:
push ecx
cmp dword ptr [esp + 0Ch], 2
push esi
mov esi, ecx
jne short loc_64ad80
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_64ad19
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_64ad19:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_64ad51
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr dummy_645FA0
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
mov eax, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [esi + 014h]
push eax
mov eax, dword ptr [esp + 01Ch]
push eax
call dword ptr [edx + 070h]
loc_64ad51:
mov al, byte ptr [esi + 019h]
test al, al
je short loc_64ad79
push -1
mov byte ptr [esi + 019h], 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0474h]
add eax, 0474h
add esp, 4
or ecx, 04000000h
mov dword ptr [eax], ecx
loc_64ad79:
mov al, 1
pop esi
pop ecx
ret 0Ch
loc_64ad80:
xor al, al
pop esi
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
