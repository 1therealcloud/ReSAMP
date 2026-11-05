.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c7c768:byte
extern unk_c7ca28:byte
public _ZN13CBulletTraces6UpdateEv
public loc_723fc0
public loc_723fd5
public loc_723feb
public loc_724001
public loc_72401d
public loc_72403f
public loc_724061
public loc_724083
public loc_7240a5
.text segment byte public use32 'CODE'
_ZN13CBulletTraces6UpdateEv:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebx
push esi
mov eax, offset unk_c7c768
xor dl, dl
push edi
loc_723fc0:
cmp byte ptr [eax - 8], dl
je short loc_723fd5
mov edi, dword ptr [eax - 4]
mov ebx, dword ptr [eax]
mov esi, ecx
sub esi, edi
cmp esi, ebx
jb short loc_723fd5
mov byte ptr [eax - 8], dl
loc_723fd5:
cmp byte ptr [eax + 024h], dl
je short loc_723feb
mov ebx, dword ptr [eax + 028h]
mov edi, dword ptr [eax + 02Ch]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_723feb
mov byte ptr [eax + 024h], dl
loc_723feb:
cmp byte ptr [eax + 050h], dl
je short loc_724001
mov ebx, dword ptr [eax + 054h]
mov edi, dword ptr [eax + 058h]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_724001
mov byte ptr [eax + 050h], dl
loc_724001:
cmp byte ptr [eax + 07Ch], dl
je short loc_72401d
mov ebx, dword ptr [eax + 080h]
mov edi, dword ptr [eax + 084h]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_72401d
mov byte ptr [eax + 07Ch], dl
loc_72401d:
cmp byte ptr [eax + 0A8h], dl
je short loc_72403f
mov ebx, dword ptr [eax + 0ACh]
mov edi, dword ptr [eax + 0B0h]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_72403f
mov byte ptr [eax + 0A8h], dl
loc_72403f:
cmp byte ptr [eax + 0D4h], dl
je short loc_724061
mov ebx, dword ptr [eax + 0D8h]
mov edi, dword ptr [eax + 0DCh]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_724061
mov byte ptr [eax + 0D4h], dl
loc_724061:
cmp byte ptr [eax + 0100h], dl
je short loc_724083
mov ebx, dword ptr [eax + 0104h]
mov edi, dword ptr [eax + 0108h]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_724083
mov byte ptr [eax + 0100h], dl
loc_724083:
cmp byte ptr [eax + 012Ch], dl
je short loc_7240a5
mov ebx, dword ptr [eax + 0130h]
mov edi, dword ptr [eax + 0134h]
mov esi, ecx
sub esi, ebx
cmp esi, edi
jb short loc_7240a5
mov byte ptr [eax + 012Ch], dl
loc_7240a5:
add eax, 0160h
cmp eax, offset unk_c7ca28
jl near ptr loc_723fc0
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
