.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb:near
extern unk_858fa8:byte
extern unk_8d5d8b:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN10C3dMarkers15PlaceMarkerConeEjR7CVectorfhhhhtfsh
public loc_726d4e
public loc_726d53
public loc_726ddb
public loc_726de6
.text segment byte public use32 'CODE'
_ZN10C3dMarkers15PlaceMarkerConeEjR7CVectorfhhhhtfsh:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_726d4e
add eax, 030h
jmp short loc_726d53
loc_726d4e:
mov eax, offset unk_b6f02c
loc_726d53:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858fa8]
fnstsw ax
test ah, 5
jnp short loc_726de6
mov al, byte ptr ds:[unk_8d5d8b]
mov edx, dword ptr [esp + 024h]
push 0
push 0
push 0
push 0
mov byte ptr [esp + 02Ch], al
mov al, byte ptr [esp + 03Ch]
push 0
push edx
mov edx, dword ptr [esp + 034h]
test al, al
mov eax, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 030h]
push edx
push ecx
je short loc_726ddb
push 5
push eax
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
ret
loc_726ddb:
push 6
push eax
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
loc_726de6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
