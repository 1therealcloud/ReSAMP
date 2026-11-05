.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_46fe60:near
extern sub_56cf20:near
extern sub_56cf90:near
extern sub_658d20:near
extern sub_658db0:near
extern unk_86fc84:byte
extern unk_86fc88:byte
public sub_65a020
public loc_65a034
public loc_65a037
public loc_65a0ae
public loc_65a0c3
public loc_65a0db
.text segment byte public use32 'CODE'
sub_65a020:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov esi, ecx
je short loc_65a034
add eax, 030h
jmp short loc_65a037
loc_65a034:
lea eax, [edi + 4]
loc_65a037:
mov ecx, dword ptr [esp + 010h]
push 1
push ecx
push eax
mov dword ptr [esi + 018h], 0
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56cf90
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_65a0c3
cmp dword ptr [eax], 0
je short loc_65a0c3
mov byte ptr [eax + 4], 1
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx]
push eax
push edi
mov ecx, esi
call near ptr sub_658d20
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_65a0ae
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0387h
jne short loc_65a0ae
mov eax, dword ptr ds:[unk_86fc88]
mov ecx, dword ptr ds:[unk_86fc84]
mov edi, dword ptr [esi + 8]
push 0
push eax
push ecx
add esi, 01Ch
push esi
mov ecx, edi
call near ptr sub_46fe60
mov dword ptr [edi + 0Ch], 6
mov eax, edi
pop edi
pop esi
ret 8
loc_65a0ae:
push 0387h
mov ecx, esi
call near ptr sub_658db0
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
ret 8
loc_65a0c3:
mov al, byte ptr [esi + 014h]
test al, al
mov ecx, esi
je short loc_65a0db
push 02BDh
call near ptr sub_658db0
pop edi
pop esi
ret 8
loc_65a0db:
push 02BCh
call near ptr sub_658db0
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
