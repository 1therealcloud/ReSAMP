.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eb690:near
public sub_5ebd70
public loc_5ebd8f
public loc_5ebd98
.text segment byte public use32 'CODE'
sub_5ebd70:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov esi, ecx
push esi
push edi
push ebx
push ebp
call near ptr sub_5eb690
test al, al
je short loc_5ebd98
loc_5ebd8f:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 0Ch
loc_5ebd98:
lea eax, [esi + 010h]
push eax
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea ecx, [esi + 020h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea edx, [esi + 030h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea eax, [esi + 040h]
push eax
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea ecx, [esi + 050h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea edx, [esi + 060h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne short loc_5ebd8f
lea eax, [esi + 070h]
push eax
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne near ptr loc_5ebd8f
lea ecx, [esi + 080h]
push ecx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
test al, al
jne near ptr loc_5ebd8f
lea edx, [esi + 090h]
push edx
push edi
push ebx
push ebp
mov ecx, esi
call near ptr sub_5eb690
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
ret 0Ch
.text ends
end
