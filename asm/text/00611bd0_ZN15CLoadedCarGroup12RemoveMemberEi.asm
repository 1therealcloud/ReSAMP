.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CLoadedCarGroup12RemoveMemberEi
public loc_611be0
public loc_611bf2
public loc_611c09
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup12RemoveMemberEi:
mov edx, ecx
mov ecx, dword ptr [esp + 4]
xor eax, eax
push esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_611be0:
movsx esi, word ptr [edx + eax*2]
cmp esi, ecx
je short loc_611bf2
inc eax
cmp eax, 017h
jl short loc_611be0
pop esi
ret 4
loc_611bf2:
cmp eax, 016h
jge short loc_611c09
push edi
lea edi, [edx + eax*2]
mov ecx, 016h
lea esi, [edi + 2]
sub ecx, eax
db 066h,0F3h,0A5h ; rep movsw word ptr es:[edi], word ptr [esi]
pop edi
loc_611c09:
mov word ptr [edx + 02Ch], 0FFFFh
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
