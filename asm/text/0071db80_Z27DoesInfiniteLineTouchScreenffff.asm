.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z31DoesInfiniteLineCrossFiniteLineffffffff:near
extern fZero:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z27DoesInfiniteLineTouchScreenffff
public loc_71dbc7
public loc_71dbcd
public loc_71dc78
.text segment byte public use32 'CODE'
_Z27DoesInfiniteLineTouchScreenffff:
fld dword ptr [esp + 4]
sub esp, 010h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_71dbcd
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_71dbcd
fild dword ptr ds:[unk_c17044]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_71dbcd
fild dword ptr ds:[unk_c17048]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_71dbcd
loc_71dbc7:
mov al, 1
add esp, 010h
ret
loc_71dbcd:
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fchs
fmul dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fchs
fmul dword ptr [esp + 020h]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fsub st(0), st(1)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
fsub st(0), st(1)
fmul dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_71dbc7
fild dword ptr ds:[unk_c17048]
fst dword ptr [esp + 8]
fsub dword ptr [esp + 018h]
fmul dword ptr [esp + 01Ch]
db 0D8h,06Ch,024h,00h ; fsubr dword ptr [esp]
fmul dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71dbc7
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 02Ch]
push edi
mov edi, dword ptr [esp + 02Ch]
push esi
push edi
push ebx
push ebp
push ecx
push edx
push 0
push edx
call near ptr _Z31DoesInfiniteLineCrossFiniteLineffffffff
add esp, 020h
test al, al
je short loc_71dc78
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
loc_71dc78:
push esi
push edi
push ebx
push ebp
push ecx
push edx
push ecx
push 0
call near ptr _Z31DoesInfiniteLineCrossFiniteLineffffffff
add esp, 020h
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
