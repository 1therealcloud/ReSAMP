.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_5FE9C0:near
extern sub_601d10:near
public sub_66aed0
public loc_66af4a
.text segment byte public use32 'CODE'
sub_66aed0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 0598h]
cmp ecx, 014h
je short loc_66af4a
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 0598h]
cmp eax, 014h
je short loc_66af4a
cmp ecx, 6
je short loc_66af4a
cmp eax, 6
je short loc_66af4a
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_66af4a
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_66af4a
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr dummy_5FE9C0
add esp, 4
test al, al
jne short loc_66af4a
mov ecx, dword ptr [esi + 0598h]
push ecx
call near ptr dummy_5FE9C0
add esp, 4
test al, al
jne short loc_66af4a
push esi
push edi
call near ptr sub_601d10
add esp, 8
test al, al
pop edi
setne al
pop esi
ret 8
loc_66af4a:
pop edi
xor al, al
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
