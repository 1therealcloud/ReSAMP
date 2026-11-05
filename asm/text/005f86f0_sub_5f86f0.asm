.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f76c0:near
public sub_5f86f0
public loc_5f8743
public loc_5f8745
.text segment byte public use32 'CODE'
sub_5f86f0:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov esi, ecx
lea eax, [esi + 014Ch]
push eax
push edi
push ebp
call near ptr sub_5f76c0
test al, al
jne short loc_5f8745
lea ecx, [esi + 0Ch]
push ecx
push edi
push ebp
mov ecx, esi
call near ptr sub_5f76c0
mov bl, al
test bl, bl
jne short loc_5f8743
lea edx, [esi + 0ACh]
push edx
push edi
push ebp
mov ecx, esi
call near ptr sub_5f76c0
lea eax, [esi + 01ECh]
push eax
push edi
push ebp
mov ecx, esi
call near ptr sub_5f76c0
loc_5f8743:
mov al, bl
loc_5f8745:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h
.text ends
end
