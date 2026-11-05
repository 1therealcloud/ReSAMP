.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager24ms_aAnimAssocDefinitionsE:byte
extern _Znwj:near
extern _animationStyleCount:byte
public sub_4d3ba0
public loc_4d3bc0
public loc_4d3bd0
public loc_4d3be5
public loc_4d3bf8
public loc_4d3c40
public loc_4d3c57
public loc_4d3c77
.text segment byte public use32 'CODE'
sub_4d3ba0:
mov eax, dword ptr ds:[_animationStyleCount]
lea ecx, [eax + eax*2]
shl ecx, 4
mov dl, byte ptr [ecx + _ZN12CAnimManager24ms_aAnimAssocDefinitionsE]
test dl, dl
lea ecx, [ecx + _ZN12CAnimManager24ms_aAnimAssocDefinitionsE]
je short loc_4d3bd0
jmp short loc_4d3bc0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d3bc0:
mov dl, byte ptr [ecx + 030h]
add ecx, 030h
inc eax
test dl, dl
jne short loc_4d3bc0
mov dword ptr ds:[_animationStyleCount], eax
loc_4d3bd0:
push esi
lea esi, [eax + eax*2]
mov eax, dword ptr [esp + 8]
shl esi, 4
add esi, offset _ZN12CAnimManager24ms_aAnimAssocDefinitionsE
mov edx, esi
sub edx, eax
loc_4d3be5:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4d3be5
mov eax, dword ptr [esp + 0Ch]
lea edx, [esi + 010h]
sub edx, eax
loc_4d3bf8:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4d3bf8
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 018h]
lea edx, [edi*4]
push edx
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 02Ch], ecx
call near ptr _Znwj
mov dword ptr [esi + 028h], eax
lea eax, [edi + edi*2]
shl eax, 3
push eax
call near ptr _Znwj
add esp, 8
xor ecx, ecx
test edi, edi
jbe short loc_4d3c57
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d3c40:
mov edx, dword ptr [esi + 028h]
mov dword ptr [edx + ecx*4], eax
mov edx, dword ptr [esi + 028h]
mov edx, dword ptr [edx + ecx*4]
inc ecx
add eax, 018h
cmp ecx, edi
mov byte ptr [edx], 0
jb short loc_4d3c40
loc_4d3c57:
mov eax, dword ptr ds:[_animationStyleCount]
inc eax
cmp eax, 091h
mov dword ptr ds:[_animationStyleCount], eax
pop edi
jge short loc_4d3c77
lea eax, [eax + eax*2]
shl eax, 4
mov byte ptr [eax + _ZN12CAnimManager24ms_aAnimAssocDefinitionsE], 0
loc_4d3c77:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
