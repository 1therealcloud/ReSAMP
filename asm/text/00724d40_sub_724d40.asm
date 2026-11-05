.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN9CColStore18HasCollisionLoadedERK7CVectori:near
extern __ftol2:near
extern fOne:byte
extern g_blendDistInv_:byte
extern unk_859aa4:byte
public sub_724d40
public loc_724d6d
public loc_724dde
public loc_724dfd
.text segment byte public use32 'CODE'
sub_724d40:
push esi
mov esi, ecx
fld dword ptr [esi + 030h]
push edi
lea edi, [esi + 030h]
call near ptr __ftol2
cmp word ptr [esi + 084h], ax
jne short loc_724d6d
fld dword ptr [esi + 034h]
call near ptr __ftol2
cmp word ptr [esi + 086h], ax
je near ptr loc_724dfd
loc_724d6d:
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 034h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [edi]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_724dfd
push 0
push edi
call near ptr _ZN9CColStore18HasCollisionLoadedERK7CVectori
add esp, 8
test al, al
je short loc_724dfd
fld dword ptr [esi + 038h]
mov edx, dword ptr [edi]
fadd dword ptr ds:[fOne]
push 0
lea eax, [esp + 010h]
push eax
push ecx
mov ecx, dword ptr [esi + 034h]
fstp dword ptr [esp]
push ecx
push edx
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
mov al, byte ptr [esp + 020h]
add esp, 014h
test al, al
je short loc_724dde
fld dword ptr [esp + 018h]
fmul dword ptr ds:[g_blendDistInv_]
fsubr st(0), st(1)
fstp dword ptr [esi + 038h]
loc_724dde:
fstp st(0)
fld dword ptr [edi]
call near ptr __ftol2
fld dword ptr [esi + 034h]
mov word ptr [esi + 084h], ax
call near ptr __ftol2
mov word ptr [esi + 086h], ax
loc_724dfd:
pop edi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
