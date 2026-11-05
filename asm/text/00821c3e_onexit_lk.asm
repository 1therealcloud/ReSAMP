.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __msize:near
extern _realloc:near
extern unk_c9d428:byte
extern unk_c9d42c:byte
public __onexit_lk
public loc_821c6e
public loc_821c94
public loc_821cb1
.text segment byte public use32 'CODE'
__onexit_lk:
push esi
push dword ptr ds:[unk_c9d42c]
call near ptr __msize
pop ecx
mov ecx, dword ptr ds:[unk_c9d428]
mov esi, eax
mov eax, dword ptr ds:[unk_c9d42c]
mov edx, ecx
sub edx, eax
add edx, 4
cmp esi, edx
jae short loc_821cb1
mov ecx, 0800h
cmp esi, ecx
jae short loc_821c6e
mov ecx, esi
loc_821c6e:
add ecx, esi
push ecx
push eax
call near ptr _realloc
test eax, eax
pop ecx
pop ecx
jne short loc_821c94
add esi, 010h
push esi
push dword ptr ds:[unk_c9d42c]
call near ptr _realloc
test eax, eax
pop ecx
pop ecx
jne short loc_821c94
pop esi
ret
loc_821c94:
mov ecx, dword ptr ds:[unk_c9d428]
sub ecx, dword ptr ds:[unk_c9d42c]
mov dword ptr ds:[unk_c9d42c], eax
sar ecx, 2
lea ecx, [eax + ecx*4]
mov dword ptr ds:[unk_c9d428], ecx
loc_821cb1:
mov dword ptr [ecx], edi
add dword ptr ds:[unk_c9d428], 4
mov eax, edi
pop esi
ret
.text ends
end
