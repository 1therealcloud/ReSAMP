.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern unk_858cdc:byte
extern unk_859060:byte
extern unk_85a310:byte
extern unk_8c8120:byte
extern unk_8c8124:byte
extern unk_8c8128:byte
extern unk_8c812c:byte
extern unk_8c8130:byte
extern unk_b61c14:byte
extern unk_b61c18:byte
public _ZN23CAEPedSpeechAudioEntity28GetSpeechContextVolumeOffsetEs
public loc_4e4b01
public loc_4e4b65
public loc_4e4b99
public loc_4e4bb8
public loc_4e4bdb
public loc_4e4c3f
public loc_4e4c73
public loc_4e4c92
public loc_4e4cb5
public loc_4e4cbe
public loc_4e4cc7
public loc_4e4cd0
public loc_4e4cdc
public loc_4e4cf4
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity28GetSpeechContextVolumeOffsetEs:
movsx eax, word ptr [esp + 4]
add eax, 0FFFFFEAFh
cmp eax, 014h
db 0Fh,087h,0DDh,01h,00h,00h ; ja 0x4e4cd0
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4e4cf4]
dd offset loc_4e4cf4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4e4cdc]
dd offset loc_4e4cdc
loc_4e4b01:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_4e4b65
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4e4b65
fld dword ptr ds:[fMinusOne]
jmp short loc_4e4bb8
loc_4e4b65:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_4e4b99
fld dword ptr ds:[fOne]
jmp short loc_4e4bb8
loc_4e4b99:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
loc_4e4bb8:
fadd qword ptr ds:[unk_85a310]
fmul qword ptr ds:[unk_859060]
fld dword ptr ds:[unk_b61c14]
fsub dword ptr ds:[unk_8c8120]
fmulp st(1), st(0)
fadd dword ptr ds:[unk_8c8120]
ret 4
loc_4e4bdb:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_4e4c3f
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fld dword ptr ds:[fMinusOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4e4c3f
fld dword ptr ds:[fMinusOne]
jmp short loc_4e4c92
loc_4e4c3f:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_4e4c73
fld dword ptr ds:[fOne]
jmp short loc_4e4c92
loc_4e4c73:
push 015h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 8]
push 017h
call near ptr _ZN6CStats12GetStatValueEt
fsubr dword ptr [esp + 0Ch]
add esp, 8
fmul dword ptr ds:[unk_858cdc]
loc_4e4c92:
fadd qword ptr ds:[unk_85a310]
fmul qword ptr ds:[unk_859060]
fld dword ptr ds:[unk_b61c18]
fsub dword ptr ds:[unk_8c8124]
fmulp st(1), st(0)
fadd dword ptr ds:[unk_8c8124]
ret 4
loc_4e4cb5:
fld dword ptr ds:[unk_8c8128]
ret 4
loc_4e4cbe:
fld dword ptr ds:[unk_8c812c]
ret 4
loc_4e4cc7:
fld dword ptr ds:[unk_8c8130]
ret 4
loc_4e4cd0:
fld dword ptr ds:[fZero]
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e4cdc:
dd offset loc_4e4cb5
dd offset loc_4e4cc7
dd offset loc_4e4b01
dd offset loc_4e4bdb
dd offset loc_4e4cbe
dd offset loc_4e4cd0
loc_4e4cf4:
db 00h,01h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,02h,03h,05h,04h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
