.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CSurfaceData__isAudGrass:near
extern _CSurfaceData__isAudGravel:near
extern _CSurfaceData__isAudLongGrass:near
extern _CSurfaceData__isAudSand:near
extern _CSurfaceData__isAudWater:near
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff:near
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_surfaceInfos:byte
extern sub_4f5f30:near
extern sub_4f6000:near
extern unk_858c14:byte
extern unk_858f08:byte
extern unk_859014:byte
extern unk_8cbcd4:byte
extern unk_8cbcd8:byte
extern unk_8cbcdc:byte
extern unk_8cbce0:byte
extern unk_8cbce4:byte
extern unk_8cbce8:byte
extern unk_8cbcec:byte
extern unk_8cbcf0:byte
extern unk_8cbcf4:byte
extern unk_8cbcf8:byte
extern unk_b6b9e0:byte
public _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams
public loc_4f8f87
public loc_4f8fb8
public loc_4f8fba
public loc_4f8fbf
public loc_4f9000
public loc_4f9033
public loc_4f9038
public loc_4f9069
public loc_4f9084
public loc_4f9086
public loc_4f9099
public loc_4f90a3
public loc_4f9107
public loc_4f91bb
public loc_4f91dd
public loc_4f91fd
public loc_4f9201
public loc_4f920f
public loc_4f921f
public loc_4f9221
public loc_4f9279
public loc_4f9289
public loc_4f92a9
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams:
sub esp, 020h
fld dword ptr ds:[fZero]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esi + 4]
test eax, eax
push edi
mov ebp, ecx
mov dword ptr [esp + 014h], 0
mov byte ptr [esp + 013h], 1
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esp + 018h], 03F800000h
mov dword ptr [esp + 020h], 0
je short loc_4f8f87
cmp eax, 9
jne near ptr loc_4f92a9
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr [edx + 0808h]
mov ebx, dword ptr [edx + 0810h]
mov al, byte ptr [edx + 0804h]
lea ecx, [edx + 080Ch]
mov dword ptr [esp + 024h], edi
mov byte ptr [esp + 034h], 2
lea edi, [edx + 0730h]
cmp ebx, 2
jmp short loc_4f8fb8
loc_4f8f87:
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr [edx + 0964h]
mov al, byte ptr [edx + 0960h]
lea ecx, [edx + 0968h]
mov ebx, 2
cmp dword ptr [ecx + 4], ebx
mov dword ptr [esp + 024h], edi
mov byte ptr [esp + 034h], 4
lea edi, [edx + 07F4h]
je short loc_4f8fba
cmp dword ptr [ecx + 0Ch], ebx
loc_4f8fb8:
jne short loc_4f8fbf
loc_4f8fba:
mov byte ptr [esp + 013h], 0
loc_4f8fbf:
test al, al
jbe near ptr loc_4f921f
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_4f921f
mov al, byte ptr [esp + 034h]
xor bl, bl
test al, al
jbe near ptr loc_4f921f
mov eax, ecx
sub edi, ecx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], edi
jmp short loc_4f9000
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4f9000:
mov edi, dword ptr [eax]
test edi, edi
je near ptr loc_4f90a3
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [ecx + eax*1]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_4f90a3
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4f9038
test bl, bl
je short loc_4f9033
cmp bl, 2
jne short loc_4f9038
loc_4f9033:
cmp edi, 2
je short loc_4f90a3
loc_4f9038:
mov eax, dword ptr [esi + 014h]
mov cl, byte ptr [eax + 048h]
cmp cl, 034h
je short loc_4f9084
cmp cl, 046h
je short loc_4f9069
cmp cl, 052h
jne short loc_4f9099
cmp bl, 1
fstp st(0)
je short loc_4f9086
cmp bl, 3
je short loc_4f9086
mov ecx, dword ptr [esi + 01Ch]
push ecx
push eax
push edi
push edx
mov ecx, ebp
call near ptr sub_4f6000
jmp short loc_4f9099
loc_4f9069:
test bl, bl
fstp st(0)
je short loc_4f9086
cmp bl, 2
je short loc_4f9086
mov ecx, dword ptr [esi + 01Ch]
push ecx
push eax
push edi
push edx
mov ecx, ebp
call near ptr sub_4f6000
jmp short loc_4f9099
loc_4f9084:
fstp st(0)
loc_4f9086:
mov ecx, dword ptr [esi + 01Ch]
push ecx
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
push edi
mov ecx, ebp
push edx
call near ptr sub_4f5f30
loc_4f9099:
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
loc_4f90a3:
mov eax, dword ptr [esp + 028h]
mov cl, byte ptr [esp + 034h]
inc bl
add eax, 4
db 03Ah,0D9h ; cmp bl, cl
mov dword ptr [esp + 028h], eax
jb near ptr loc_4f9000
fstp st(0)
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4f9221
cmp byte ptr [ebp + 080h], 2
jne short loc_4f9107
fld dword ptr ds:[unk_8cbcf0]
mov ecx, dword ptr ds:[unk_8cbcf8]
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], ecx
fadd dword ptr ds:[unk_8cbcec]
fstp dword ptr [esp + 018h]
jmp near ptr loc_4f9221
loc_4f9107:
movzx edx, byte ptr [edx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGrass
test al, al
jne near ptr loc_4f91dd
mov eax, dword ptr [esi + 010h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudLongGrass
test al, al
jne near ptr loc_4f91dd
mov edx, dword ptr [esi + 010h]
movzx eax, byte ptr [edx + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudGravel
test al, al
jne short loc_4f91bb
mov ecx, dword ptr [esi + 010h]
movzx edx, byte ptr [ecx + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudSand
test al, al
jne short loc_4f91bb
mov eax, dword ptr [esi + 010h]
movzx ecx, byte ptr [eax + 0BAh]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isAudWater
test al, al
jne short loc_4f91bb
fld dword ptr ds:[unk_8cbce8]
mov al, byte ptr [ebp + 080h]
cmp al, 1
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], 018h
fadd dword ptr ds:[unk_8cbce4]
fstp dword ptr [esp + 018h]
jne short loc_4f9201
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858f08]
jmp short loc_4f91fd
loc_4f91bb:
fld dword ptr ds:[unk_8cbcd8]
mov dword ptr [esp + 01Ch], 8
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 020h], 0C1100000h
fadd dword ptr ds:[unk_8cbcd4]
jmp short loc_4f91fd
loc_4f91dd:
fld dword ptr ds:[unk_8cbce0]
mov dword ptr [esp + 01Ch], 6
fmul dword ptr [esp + 014h]
mov dword ptr [esp + 020h], 0C1400000h
fadd dword ptr ds:[unk_8cbcdc]
loc_4f91fd:
fstp dword ptr [esp + 018h]
loc_4f9201:
mov al, byte ptr [ebp + 080h]
cmp al, 5
je short loc_4f920f
cmp al, 4
jne short loc_4f9221
loc_4f920f:
fld dword ptr ds:[unk_8cbcf4]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
jmp short loc_4f9221
loc_4f921f:
fstp st(0)
loc_4f9221:
movzx edx, byte ptr [esp + 034h]
mov dword ptr [esp + 034h], edx
fild dword ptr [esp + 034h]
fdivr dword ptr [esp + 014h]
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 041h
jne short loc_4f9279
mov eax, dword ptr [esp + 014h]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
fld dword ptr ds:[unk_b6b9e0]
add esp, 4
fadd dword ptr [esp + 020h]
fadd st(0), st(1)
fstp dword ptr [esp + 034h]
fstp st(0)
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 5
jp short loc_4f9289
loc_4f9279:
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esp + 034h], 0C2C80000h
loc_4f9289:
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push ecx
push edx
push eax
mov ecx, ebp
call near ptr _ZN21CAEVehicleAudioEntity13PlaySkidSoundEsff
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_4f92a9:
pop edi
fstp st(0)
pop esi
pop ebp
pop ebx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
