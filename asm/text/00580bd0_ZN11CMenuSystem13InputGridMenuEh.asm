.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZN4CPad16GetAnaloguePadUpEv:near
extern _ZN4CPad18GetAnaloguePadDownEv:near
extern _ZN4CPad18GetAnaloguePadLeftEv:near
extern _ZN4CPad19GetAnaloguePadRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern unk_b7317a:byte
extern unk_b733ea:byte
public _ZN11CMenuSystem13InputGridMenuEh
public loc_580bef
public loc_580c01
public loc_580c29
public loc_580c4c
public loc_580c6b
public loc_580ca9
public loc_580cce
public loc_580d0c
public loc_580d3a
public loc_580d78
public loc_580d91
public loc_580dcf
public loc_580df3
.text segment byte public use32 'CODE'
_ZN11CMenuSystem13InputGridMenuEh:
push ebx
push esi
push edi
push 0
call near ptr _ZN4CPad6GetPadEi
mov bl, byte ptr [esp + 014h]
add esp, 4
cmp word ptr [eax + 020h], 0
je short loc_580bef
cmp word ptr [eax + 050h], 0
je short loc_580c29
loc_580bef:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_580c01
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_580c4c
loc_580c01:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ea], 0
je short loc_580c4c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7317a], 0
jne short loc_580c4c
loc_580c29:
movzx eax, bl
mov eax, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0415h]
movsx edx, cl
cmp byte ptr [edx + eax*1 + 03D6h], 0
je short loc_580c4c
mov byte ptr [eax + 0416h], cl
loc_580c4c:
movzx esi, bl
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0416h]
cmp cl, byte ptr [eax + 0415h]
je short loc_580c6b
mov byte ptr [eax + 0416h], 09Dh
loc_580c6b:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad16GetAnaloguePadUpEv
test al, al
jne short loc_580ca9
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [edx + 03F9h]
test al, al
je short loc_580cce
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010h], 0
je short loc_580cce
cmp word ptr [eax + 040h], 0
jne short loc_580cce
loc_580ca9:
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [ecx + 0415h]
mov dl, byte ptr [ecx + 03F7h]
movzx edi, dl
movsx ebx, al
cmp ebx, edi
jl short loc_580cce
sub al, dl
mov byte ptr [ecx + 0415h], al
loc_580cce:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadDownEv
test al, al
jne short loc_580d0c
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F9h]
test cl, cl
je short loc_580d3a
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], 0
je short loc_580d3a
cmp word ptr [eax + 042h], 0
jne short loc_580d3a
loc_580d0c:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F7h]
movzx edi, byte ptr [eax + 03F6h]
mov dl, byte ptr [eax + 0415h]
movzx ebx, cl
sub edi, ebx
movsx ebx, dl
cmp ebx, edi
jge short loc_580d3a
add cl, dl
mov byte ptr [eax + 0415h], cl
loc_580d3a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadLeftEv
test al, al
jne short loc_580d78
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [ecx + 03F9h]
test al, al
je short loc_580d91
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 014h], 0
je short loc_580d91
cmp word ptr [eax + 044h], 0
jne short loc_580d91
loc_580d78:
mov ecx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [ecx + 0415h]
test al, al
jle short loc_580d91
dec al
mov byte ptr [ecx + 0415h], al
loc_580d91:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad19GetAnaloguePadRightEv
test al, al
jne short loc_580dcf
mov edx, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [edx + 03F9h]
test al, al
je short loc_580df3
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 016h], 0
je short loc_580df3
cmp word ptr [eax + 046h], 0
jne short loc_580df3
loc_580dcf:
mov esi, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esi + 0415h]
movzx ecx, byte ptr [esi + 03F6h]
movsx edx, al
dec ecx
cmp edx, ecx
jge short loc_580df3
inc al
mov byte ptr [esi + 0415h], al
loc_580df3:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
