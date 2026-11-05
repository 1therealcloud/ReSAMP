.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
public __rpD3D9VertexShaderUpdateLightsColors
public loc_761753
public loc_76177a
public loc_761788
public loc_761790
public loc_7617b9
public loc_7617c6
public loc_7617ce
public loc_7617f7
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderUpdateLightsColors:
mov eax, dword ptr [esp + 4]
push esi
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, eax
add eax, 010h
fstp dword ptr [eax - 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 0Ch]
fstp dword ptr [eax - 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 8]
fstp dword ptr [eax - 8]
mov cl, byte ptr [esi]
and ecx, 0Fh
jbe short loc_76177a
loc_761753:
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 010h]
add eax, 010h
add eax, 010h
dec ecx
fstp dword ptr [eax - 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 0Ch]
fstp dword ptr [eax - 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 8]
fstp dword ptr [eax - 8]
jne short loc_761753
loc_76177a:
xor edx, edx
mov ecx, 0
mov dl, byte ptr [esi]
shr edx, 4
je short loc_7617b9
loc_761788:
test cl, 3
jne short loc_761790
add eax, 010h
loc_761790:
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 010h]
add eax, 010h
add eax, 010h
inc ecx
cmp ecx, edx
fstp dword ptr [eax - 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 0Ch]
fstp dword ptr [eax - 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 8]
fstp dword ptr [eax - 8]
jb short loc_761788
loc_7617b9:
mov dl, byte ptr [esi + 1]
mov ecx, 0
and edx, 0Fh
jbe short loc_7617f7
loc_7617c6:
test cl, 3
jne short loc_7617ce
add eax, 010h
loc_7617ce:
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 030h]
add eax, 030h
add eax, 010h
inc ecx
cmp ecx, edx
fstp dword ptr [eax - 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 0Ch]
fstp dword ptr [eax - 0Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [eax - 8]
fstp dword ptr [eax - 8]
jb short loc_7617c6
loc_7617f7:
mov ecx, dword ptr ds:[__RwD3DDevice]
sub eax, edi
shr eax, 4
mov edx, dword ptr [ecx]
push eax
push edi
push 4
push ecx
call dword ptr [edx + 0178h]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
