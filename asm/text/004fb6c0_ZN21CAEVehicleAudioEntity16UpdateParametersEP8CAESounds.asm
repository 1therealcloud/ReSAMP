.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound9StopSoundEv:near
extern _ZN8CWeather14UnderWaternessE:byte
extern sub_4f6150:near
extern sub_4f96a0:near
extern unk_858b8c:byte
public _ZN21CAEVehicleAudioEntity16UpdateParametersEP8CAESounds
public loc_4fb706
public loc_4fb709
public loc_4fb73f
public loc_4fb75c
public loc_4fb76f
public loc_4fb782
public loc_4fb795
public loc_4fb7a8
public loc_4fb7bb
public loc_4fb7cb
public loc_4fb7d0
public loc_4fb7e5
public loc_4fb7f1
public loc_4fb803
public loc_4fb819
public loc_4fb828
public loc_4fb82b
public loc_4fb847
public loc_4fb855
public loc_4fb87c
public loc_4fb8a8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity16UpdateParametersEP8CAESounds:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
xor ebx, ebx
cmp edi, ebx
mov esi, ecx
je near ptr loc_4fb8a8
mov eax, dword ptr [edi + 0Ch]
cmp eax, 05Dh
je near ptr loc_4fb87c
cmp eax, 063h
mov bp, word ptr [esp + 024h]
jne short loc_4fb73f
cmp bp, -1
je near ptr loc_4fb8a8
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4fb706
lea eax, [ecx + 030h]
jmp short loc_4fb709
loc_4fb706:
add eax, 4
loc_4fb709:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN8CAESound11SetPositionE7CVector
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_4fb73f
mov ecx, edi
call near ptr _ZN8CAESound9StopSoundEv
loc_4fb73f:
cmp bp, -1
jne near ptr loc_4fb7f1
cmp edi, dword ptr [esi + 0158h]
jne short loc_4fb75c
mov dword ptr [esi + 0158h], ebx
jmp near ptr loc_4fb847
loc_4fb75c:
cmp edi, dword ptr [esi + 0160h]
jne short loc_4fb76f
mov dword ptr [esi + 0160h], ebx
jmp near ptr loc_4fb847
loc_4fb76f:
cmp edi, dword ptr [esi + 0168h]
jne short loc_4fb782
mov dword ptr [esi + 0168h], ebx
jmp near ptr loc_4fb847
loc_4fb782:
cmp edi, dword ptr [esi + 0170h]
jne short loc_4fb795
mov dword ptr [esi + 0170h], ebx
jmp near ptr loc_4fb847
loc_4fb795:
cmp edi, dword ptr [esi + 0178h]
jne short loc_4fb7a8
mov dword ptr [esi + 0178h], ebx
jmp near ptr loc_4fb847
loc_4fb7a8:
cmp edi, dword ptr [esi + 017Ch]
jne short loc_4fb7bb
mov dword ptr [esi + 017Ch], ebx
jmp near ptr loc_4fb847
loc_4fb7bb:
cmp edi, dword ptr [esi + 0180h]
jne short loc_4fb7cb
mov dword ptr [esi + 0180h], ebx
jmp short loc_4fb847
loc_4fb7cb:
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4fb7d0:
movsx ecx, ax
cmp edi, dword ptr [esi + ecx*8 + 0E8h]
je short loc_4fb7e5
inc eax
db 066h,03Dh,0Ch,00h ; cmp ax, 0xc
jl short loc_4fb7d0
jmp short loc_4fb847
loc_4fb7e5:
movsx edx, ax
mov dword ptr [esi + edx*8 + 0E8h], ebx
jmp short loc_4fb847
loc_4fb7f1:
mov al, byte ptr [esi + 080h]
cmp al, 5
je short loc_4fb803
cmp al, 4
je short loc_4fb803
cmp al, 6
jne short loc_4fb819
loc_4fb803:
cmp edi, dword ptr [esi + 0100h]
jne short loc_4fb819
lea eax, [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_4f96a0
jmp short loc_4fb82b
loc_4fb819:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_4fb828
lea eax, [ecx + 030h]
jmp short loc_4fb82b
loc_4fb828:
add eax, 4
loc_4fb82b:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN8CAESound11SetPositionE7CVector
loc_4fb847:
mov al, byte ptr [esi + 080h]
db 03Ah,0C3h ; cmp al, bl
je short loc_4fb855
cmp al, 1
jne short loc_4fb8a8
loc_4fb855:
cmp edi, dword ptr [esi + 0108h]
jne short loc_4fb8a8
mov cx, word ptr [esi + 0148h]
mov word ptr [esi + 014Ah], cx
mov word ptr [esi + 0148h], bp
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
loc_4fb87c:
mov eax, dword ptr [edi + 8]
cmp eax, ebx
je short loc_4fb8a8
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [edx + 05Dh]
mov dword ptr [esp + 024h], ecx
push eax
mov ecx, esi
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
call near ptr sub_4f6150
fadd dword ptr [esp + 024h]
fstp dword ptr [edi + 014h]
loc_4fb8a8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
