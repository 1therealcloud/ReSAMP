.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
public _sub_608860
public loc_608870
public loc_608880
public loc_6088a0
public loc_6088a4
public loc_6088a9
public loc_6088bb
.text segment byte public use32 'CODE'
_sub_608860:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
push esi
push edi
xor edi, edi
loc_608870:
movzx eax, di
imul eax, eax, 034h
mov esi, edx
lea eax, [eax + ebp*1 + 4]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_608880:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_6088a4
test cl, cl
je short loc_6088a0
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_6088a4
add eax, 2
add esi, 2
test cl, cl
jne short loc_608880
loc_6088a0:
xor eax, eax
jmp short loc_6088a9
loc_6088a4:
sbb eax, eax
sbb eax, -1
loc_6088a9:
test eax, eax
je short loc_6088bb
inc edi
cmp di, 02Bh
jb short loc_608870
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_6088bb:
movzx eax, di
imul eax, eax, 034h
pop edi
pop esi
add eax, ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
