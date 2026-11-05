.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern sub_4b8bf0:near
public sub_4bc4b0
public loc_4bc4de
public loc_4bc4f5
public loc_4bc509
public loc_4bc515
public loc_4bc52a
public loc_4bc537
public loc_4bc541
.text segment byte public use32 'CODE'
sub_4bc4b0:
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
mov esi, ecx
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 020h
je short loc_4bc541
push edi
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_4bc515
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4bc4de
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4bc4de:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov dword ptr [esi + 4], eax
je short loc_4bc4f5
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4bc4f5:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi + 0Ch], 0
je short loc_4bc509
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4bc509:
pop edi
mov dword ptr [esi + 8], 0
pop esi
ret 8
loc_4bc515:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4bc52a
mov ecx, esi
call near ptr sub_4b8bf0
mov dword ptr [esi + 4], 0
loc_4bc52a:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4bc537
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4bc537:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
mov dword ptr [esi + 8], eax
loc_4bc541:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
