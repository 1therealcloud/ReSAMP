.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4e0380
public loc_4e038f
.text segment byte public use32 'CODE'
sub_4e0380:
mov al, byte ptr [ecx + 014h]
test al, al
jne short loc_4e038f
mov eax, 0FFFFFFFFh
ret 8
loc_4e038f:
movsx edx, word ptr [esp + 8]
movzx eax, word ptr [esp + 4]
imul edx, edx, 012D4h
mov ecx, dword ptr [ecx]
add eax, 2
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
mov eax, dword ptr [eax + ecx*1]
ret 8
.text ends
end
