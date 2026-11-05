.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
public _ZN9CPedStats14GetPedStatTypeEPc
public loc_6088e0
public loc_6088f0
public loc_608910
public loc_608914
public loc_608919
public loc_60892e
.text segment byte public use32 'CODE'
_ZN9CPedStats14GetPedStatTypeEPc:
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
loc_6088e0:
movzx eax, di
imul eax, eax, 034h
mov esi, ebp
lea eax, [eax + edx*1 + 4]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6088f0:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_608914
test cl, cl
je short loc_608910
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_608914
add eax, 2
add esi, 2
test cl, cl
jne short loc_6088f0
loc_608910:
xor eax, eax
jmp short loc_608919
loc_608914:
sbb eax, eax
sbb eax, -1
loc_608919:
test eax, eax
je short loc_60892e
inc edi
cmp di, 02Bh
jb short loc_6088e0
pop edi
pop esi
pop ebp
mov eax, 010h
pop ebx
ret
loc_60892e:
movzx eax, di
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
