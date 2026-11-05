.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
public _Z30IsDummyPointerValid_NotInWorldP6CDummy
public loc_5325fb
public loc_532627
.text segment byte public use32 'CODE'
_Z30IsDummyPointerValid_NotInWorldP6CDummy:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_5325fb
xor al, al
ret
loc_5325fb:
push esi
mov esi, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
sub eax, dword ptr [esi]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_532627
cmp edx, dword ptr [esi + 8]
jg short loc_532627
mov eax, 1
pop esi
ret
loc_532627:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
