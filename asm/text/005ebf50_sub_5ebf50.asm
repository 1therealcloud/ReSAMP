.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb7b0:near
public sub_5ebf50
public loc_5ec01f
.text segment byte public use32 'CODE'
sub_5ebf50:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov esi, ecx
lea eax, [esi + 010h]
push eax
push edi
push ebx
push ebp
call near ptr sub_5eb7b0
test eax, eax
jne near ptr loc_5ec01f
push esi
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne near ptr loc_5ec01f
lea ecx, [esi + 020h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne near ptr loc_5ec01f
lea edx, [esi + 030h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea eax, [esi + 040h]
push eax
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea ecx, [esi + 050h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea edx, [esi + 060h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea eax, [esi + 070h]
push eax
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea ecx, [esi + 080h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
test eax, eax
jne short loc_5ec01f
lea edx, [esi + 090h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb7b0
loc_5ec01f:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
