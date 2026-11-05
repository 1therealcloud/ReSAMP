.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEMP3BankLoader17IsSoundBankLoadedEts
public loc_4e022c
.text segment byte public use32 'CODE'
_ZN16CAEMP3BankLoader17IsSoundBankLoadedEts:
mov al, byte ptr [ecx + 014h]
test al, al
jne short loc_4e022c
xor al, al
ret 8
loc_4e022c:
movsx eax, word ptr [esp + 8]
mov ecx, dword ptr [ecx]
imul eax, eax, 012D4h
movsx edx, word ptr [eax + ecx*1 + 010h]
movzx eax, word ptr [esp + 4]
cmp edx, eax
sete al
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
