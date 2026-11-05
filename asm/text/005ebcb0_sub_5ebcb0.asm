.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb640:near
public sub_5ebcb0
public loc_5ebcc3
public loc_5ebcca
.text segment byte public use32 'CODE'
sub_5ebcb0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push esi
push edi
call near ptr sub_5eb640
test al, al
je short loc_5ebcca
loc_5ebcc3:
pop edi
mov al, 1
pop esi
ret 4
loc_5ebcca:
lea eax, [esi + 010h]
push eax
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea ecx, [esi + 020h]
push ecx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea edx, [esi + 030h]
push edx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea eax, [esi + 040h]
push eax
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea ecx, [esi + 050h]
push ecx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea edx, [esi + 060h]
push edx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea eax, [esi + 070h]
push eax
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne short loc_5ebcc3
lea ecx, [esi + 080h]
push ecx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
jne near ptr loc_5ebcc3
lea edx, [esi + 090h]
push edx
push edi
mov ecx, esi
call near ptr sub_5eb640
test al, al
pop edi
setne al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
