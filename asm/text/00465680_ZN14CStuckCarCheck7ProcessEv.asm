.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CPathFind__FindNthNodeClosestToCoors:near
extern TheCamera:byte
extern ThePaths:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CTheScripts14UpsideDownCarsE:byte
extern _ZN14CStuckCarCheck17ResetArrayElementEt:near
extern _ZN14CStuckCarCheck20AttemptToWarpVehicleEP8CVehicleR7CVectorf:near
extern _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CPathFind22FindNodeCoorsForScriptE12CNodeAddressPb:near
extern _ZNK7CEntity14GetBoundCentreEv:near
extern sub_450320:near
extern sub_450780:near
public _ZN14CStuckCarCheck7ProcessEv
public loc_4656a0
public loc_4656a4
public loc_4656fe
public loc_465701
public loc_46573a
public loc_46573e
public loc_465752
public loc_46576f
public loc_465787
public loc_465796
public loc_46579e
public loc_46583c
public loc_465850
public loc_465868
public loc_46586b
public loc_465905
public loc_465907
public loc_465918
public loc_465924
public loc_465927
public loc_46593f
public loc_465949
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck7ProcessEv:
sub esp, 04Ch
push ebx
push ebp
push esi
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
xor ebx, ebx
push edi
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 01Ch], ebx
lea ebp, [ecx + 0Ch]
jmp short loc_4656a4
loc_4656a0:
mov esi, dword ptr [esp + 020h]
loc_4656a4:
mov ecx, dword ptr [ebp - 0Ch]
test ecx, ecx
jl near ptr loc_465949
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + edi*1], cl
jne near ptr loc_46593f
mov ecx, dword ptr [edx]
imul eax, eax, 0A18h
add eax, ecx
mov edi, eax
test edi, edi
je near ptr loc_46593f
mov eax, dword ptr [edi + 0460h]
test eax, eax
je near ptr loc_465918
mov eax, dword ptr [ebp + 0Ch]
add eax, dword ptr [ebp + 4]
cmp esi, eax
jbe short loc_465752
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_4656fe
add ecx, 030h
jmp short loc_465701
loc_4656fe:
lea ecx, [edi + 4]
loc_465701:
fld dword ptr [ecx]
fsub dword ptr [ebp - 8]
fld dword ptr [ecx + 4]
fsub dword ptr [ebp - 4]
fld dword ptr [ecx + 8]
fsub dword ptr [ebp]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr [ebp + 8]
fnstsw ax
test ah, 5
jp short loc_46573a
mov byte ptr [ebp + 010h], 1
jmp short loc_46573e
loc_46573a:
mov byte ptr [ebp + 010h], 0
loc_46573e:
mov edx, dword ptr [ecx]
mov dword ptr [ebp - 8], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [ebp - 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [ebp], ecx
mov dword ptr [ebp + 4], esi
loc_465752:
mov al, byte ptr [ebp + 011h]
test al, al
je near ptr loc_465949
mov al, byte ptr [ebp + 012h]
xor bl, bl
test al, al
je short loc_46576f
mov al, byte ptr [ebp + 010h]
test al, al
je short loc_46576f
mov bl, 1
loc_46576f:
mov al, byte ptr [ebp + 013h]
test al, al
je short loc_465787
push edi
mov ecx, offset _ZN11CTheScripts14UpsideDownCarsE
call near ptr _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
test al, al
je short loc_465787
mov bl, 1
loc_465787:
mov al, byte ptr [ebp + 014h]
test al, al
je short loc_465796
mov eax, dword ptr [edi + 040h]
test ah, 1
jne short loc_46579e
loc_465796:
test bl, bl
je near ptr loc_465949
loc_46579e:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
mov eax, edx
push eax
lea ecx, [esp + 03Ch]
push ecx
mov ecx, edi
mov dword ptr [esp + 02Ch], edx
call near ptr _ZNK7CEntity14GetBoundCentreEv
push eax
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
test al, al
jne near ptr loc_465949
mov al, byte ptr [ebp + 015h]
test al, al
jge short loc_46583c
mov ecx, dword ptr [edi + 0394h]
mov eax, dword ptr [edi + 0390h]
lea edx, [esp + 012h]
push edx
lea edx, [esp + 018h]
push edx
push ecx
push eax
lea eax, [esp + 054h]
push eax
mov ecx, offset ThePaths
call near ptr sub_450780
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 034h], eax
mov al, byte ptr [esp + 012h]
test al, al
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
je near ptr loc_465949
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
lea edx, [esp + 030h]
push edx
push edi
call near ptr _ZN14CStuckCarCheck20AttemptToWarpVehicleEP8CVehicleR7CVectorf
jmp near ptr loc_465949
loc_46583c:
xor bl, bl
test al, al
mov byte ptr [esp + 011h], bl
jle near ptr loc_465949
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_465850:
mov al, byte ptr [esp + 011h]
test al, al
jne near ptr loc_465949
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_465868
add eax, 030h
jmp short loc_46586b
loc_465868:
lea eax, [edi + 4]
loc_46586b:
push 0
push 0
push 0
movzx ecx, bl
push ecx
mov ecx, dword ptr [eax]
push 1
push 0
push 0497423FEh
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 054h]
push ecx
mov ecx, offset ThePaths
mov dword ptr [edx + 8], eax
call near ptr CPathFind__FindNthNodeClosestToCoors
mov esi, dword ptr [eax]
lea edx, [esp + 013h]
push edx
push esi
lea eax, [esp + 058h]
push eax
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeCoorsForScriptE12CNodeAddressPb
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 034h], eax
mov al, byte ptr [esp + 013h]
test al, al
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
je short loc_465905
push esi
mov ecx, offset ThePaths
call near ptr sub_450320
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
lea edx, [esp + 030h]
push edx
push edi
call near ptr _ZN14CStuckCarCheck20AttemptToWarpVehicleEP8CVehicleR7CVectorf
test al, al
je short loc_465905
mov byte ptr [esp + 011h], 1
jmp short loc_465907
loc_465905:
inc bl
loc_465907:
movsx eax, byte ptr [ebp + 015h]
movzx ecx, bl
cmp ecx, eax
jl near ptr loc_465850
jmp short loc_465949
loc_465918:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_465924
add eax, 030h
jmp short loc_465927
loc_465924:
lea eax, [edi + 4]
loc_465927:
mov ecx, dword ptr [eax]
lea edx, [ebp - 8]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dword ptr [ebp + 4], esi
jmp short loc_465949
loc_46593f:
mov ecx, dword ptr [esp + 018h]
push ebx
call near ptr _ZN14CStuckCarCheck17ResetArrayElementEt
loc_465949:
mov ebx, dword ptr [esp + 01Ch]
inc ebx
add ebp, 024h
cmp ebx, 010h
mov dword ptr [esp + 01Ch], ebx
jb near ptr loc_4656a0
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
