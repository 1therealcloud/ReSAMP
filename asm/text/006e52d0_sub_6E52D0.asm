.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
public _sub_6E52D0
.text segment byte public use32 'CODE'
_sub_6E52D0:
fld dword ptr ds:[fOne]
push ebx
fsub dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
fmul st(0), st(1)
movsx ecx, byte ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
movsx eax, bl
fmul dword ptr [esp + 030h]
mov dword ptr [esp + 0Ch], eax
faddp st(1), st(0)
fstp dword ptr [esi]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fstp dword ptr [esi + 4]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fstp dword ptr [esi + 8]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fmul st(0), st(1)
fild dword ptr [esp + 0Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
call near ptr __ftol2
movsx edx, bh
mov dword ptr [esp + 0Ch], edx
mov byte ptr [esi + 0Ch], al
movsx eax, byte ptr [esp + 02Dh]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
fmul st(0), st(1)
fild dword ptr [esp + 0Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
call near ptr __ftol2
fstp st(0)
mov byte ptr [esi + 0Dh], al
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
