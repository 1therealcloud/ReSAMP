.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10COcclusion22ProcessBeforeRenderingEv:near
extern _ZN10CStreaming19StartRenderEntitiesEv:near
extern _ZN7CCamera21CalculateGroundHeightEj:near
extern _ZN8CMirrors25BeforeConstructRenderListEv:near
extern _ZN9CRenderer16ms_fFarClipPlaneE:byte
extern _ZN9CRenderer18ms_lowLodDistScaleE:byte
extern _ZN9CRenderer19ms_nNoOfVisibleLodsE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21ProcessLodRenderListsEv:near
extern _ZN9CRenderer23ms_nNoOfVisibleEntitiesE:byte
extern _ZN9CRenderer24ms_bRenderOutsideTunnelsE:byte
extern _ZN9CRenderer25ms_nNoOfInVisibleEntitiesE:byte
extern _ZN9CRenderer9ScanWorldEv:near
extern fOne:byte
extern sub_72d9f0:near
extern unk_85862c:byte
extern unk_858b40:byte
extern unk_8cd808:byte
extern unk_8cd80c:byte
extern unk_8cd810:byte
extern unk_b6f02c:byte
extern unk_b6f038:byte
extern unk_b6f03c:byte
extern unk_b6f97c:byte
extern unk_b745c0:byte
extern unk_b745cc:byte
extern unk_b745d0:byte
extern unk_b7684c:byte
extern unk_b76851:byte
extern unk_b76874:byte
extern unk_b76878:byte
extern unk_b7c548:byte
extern unk_c8e0e0:byte
extern unk_c900c8:byte
public _ZN9CRenderer19ConstructRenderListEv
public loc_5556f3
public loc_5556f8
public loc_555732
public loc_555739
public loc_55578e
public loc_5557ac
public loc_5557d8
public loc_5557da
public loc_5557e8
public loc_5557ed
public loc_555826
public loc_55583c
public loc_55583e
public loc_555844
public loc_555882
public loc_5558ab
public loc_5558b1
.text segment byte public use32 'CODE'
_ZN9CRenderer19ConstructRenderListEv:
push ecx
mov eax, dword ptr ds:[unk_b6f03c]
push ebx
xor ebx, ebx
cmp eax, ebx
push esi
je short loc_5556f3
add eax, 030h
jmp short loc_5556f8
loc_5556f3:
mov eax, offset unk_b6f02c
loc_5556f8:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr sub_72d9f0
add esp, 0Ch
test eax, 0880h
setne cl
test al, al
mov byte ptr ds:[unk_b745c0], cl
js short loc_555732
test ah, 8
mov byte ptr ds:[_ZN9CRenderer24ms_bRenderOutsideTunnelsE], bl
jne short loc_555739
loc_555732:
mov byte ptr ds:[_ZN9CRenderer24ms_bRenderOutsideTunnelsE], 1
loc_555739:
push -1
mov dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE], 03F800000h
mov byte ptr ds:[unk_b76851], bl
call near ptr _Z13FindPlayerPedi
mov esi, eax
add esp, 4
cmp esi, ebx
je near ptr loc_55583e
cmp byte ptr [esi + 02Fh], bl
jne near ptr loc_55583e
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
fstp dword ptr [esp + 8]
push 2
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_55578e
lea eax, [esi + 4]
loc_55578e:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_5557d8
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_5557ac
lea eax, [esi + 4]
loc_5557ac:
fld dword ptr [eax + 8]
fsub st(0), st(1)
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5557da
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_5557da
mov byte ptr ds:[unk_b76851], 1
jmp short loc_5557da
loc_5557d8:
fstp st(0)
loc_5557da:
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
je short loc_5557e8
add eax, 030h
jmp short loc_5557ed
loc_5557e8:
mov eax, offset unk_b6f02c
loc_5557ed:
fld dword ptr [eax + 8]
fcom dword ptr ds:[unk_8cd808]
fnstsw ax
test ah, 041h
jne short loc_55583c
fsub dword ptr ds:[unk_8cd808]
fld dword ptr ds:[unk_8cd80c]
fsub dword ptr ds:[unk_8cd808]
fdivp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_555826
fstp st(0)
fld dword ptr ds:[fOne]
loc_555826:
fld dword ptr ds:[unk_8cd810]
fsub dword ptr ds:[fOne]
fmulp st(1), st(0)
fadd dword ptr ds:[fOne]
jmp short loc_555844
loc_55583c:
fstp st(0)
loc_55583e:
fld dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE]
loc_555844:
fld dword ptr ds:[unk_b7c548]
fmul st(0), st(1)
fstp dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE]
fstp st(0)
call near ptr _ZN8CMirrors25BeforeConstructRenderListEv
call near ptr _ZN10COcclusion22ProcessBeforeRenderingEv
mov ecx, dword ptr ds:[unk_b6f03c]
cmp ecx, ebx
mov dword ptr ds:[_ZN9CRenderer23ms_nNoOfVisibleEntitiesE], ebx
mov dword ptr ds:[_ZN9CRenderer19ms_nNoOfVisibleLodsE], ebx
mov dword ptr ds:[_ZN9CRenderer25ms_nNoOfInVisibleEntitiesE], ebx
lea eax, [ecx + 030h]
jne short loc_555882
mov eax, offset unk_b6f02c
loc_555882:
cmp ecx, ebx
mov edx, dword ptr [eax]
mov dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE], edx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b76874], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_b76878], eax
je short loc_5558ab
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
jmp short loc_5558b1
loc_5558ab:
fld dword ptr ds:[unk_b6f038]
loc_5558b1:
mov ecx, dword ptr ds:[unk_b6f97c]
fstp dword ptr ds:[unk_b7684c]
fld dword ptr [ecx + 084h]
mov dword ptr ds:[unk_b745d0], offset unk_c8e0e0
fstp dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE]
mov dword ptr ds:[unk_b745cc], offset unk_c900c8
call near ptr _ZN9CRenderer9ScanWorldEv
call near ptr _ZN9CRenderer21ProcessLodRenderListsEv
pop esi
pop ebx
add esp, 4
jmp near ptr _ZN10CStreaming19StartRenderEntitiesEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
