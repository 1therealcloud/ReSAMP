.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4e0250
public loc_4e025c
.text segment byte public use32 'CODE'
sub_4e0250:
mov al, byte ptr [ecx + 014h]
test al, al
jne short loc_4e025c
xor al, al
ret 8
loc_4e025c:
movsx eax, word ptr [esp + 8]
mov ecx, dword ptr [ecx]
imul eax, eax, 012D4h
movsx edx, word ptr [eax + ecx*1 + 010h]
movzx eax, word ptr [esp + 4]
cmp edx, eax
sete al
test al, al
setne al
ret 8
.text ends
end
