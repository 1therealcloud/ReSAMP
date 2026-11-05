.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools25ms_pPtrNodeDoubleLinkPoolE:byte
public _ZN18CPtrListDoubleLink5FlushEv
public loc_552480
public loc_552491
public loc_55249d
public loc_5524a9
public loc_5524d8
public loc_5524de
.text segment byte public use32 'CODE'
_ZN18CPtrListDoubleLink5FlushEv:
push edi
mov edi, dword ptr [ecx]
test edi, edi
je short loc_5524de
push ebx
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_552480:
mov esi, dword ptr [ecx]
mov eax, edi
cmp esi, eax
lea edx, [edi + 4]
mov edi, dword ptr [edx]
jne short loc_552491
mov esi, edi
mov dword ptr [ecx], esi
loc_552491:
mov esi, dword ptr [eax + 8]
test esi, esi
je short loc_55249d
mov ebx, dword ptr [edx]
mov dword ptr [esi + 4], ebx
loc_55249d:
mov edx, dword ptr [edx]
test edx, edx
je short loc_5524a9
mov esi, dword ptr [eax + 8]
mov dword ptr [edx + 8], esi
loc_5524a9:
mov esi, dword ptr ds:[_ZN6CPools25ms_pPtrNodeDoubleLinkPoolE]
sub eax, dword ptr [esi]
mov edx, eax
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esi + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [esi + 0Ch]
jge short loc_5524d8
mov dword ptr [esi + 0Ch], edx
loc_5524d8:
test edi, edi
jne short loc_552480
pop esi
pop ebx
loc_5524de:
pop edi
ret
.text ends
end
