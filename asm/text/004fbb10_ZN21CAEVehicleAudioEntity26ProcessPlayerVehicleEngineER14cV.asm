.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN10CCullZones29DoExtraAirResistanceForPlayerEv:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern sub_4f4f70:near
extern sub_4f4ff0:near
extern sub_4f56d0:near
extern sub_4f5d00:near
extern sub_4f5e50:near
extern sub_4f7a50:near
extern sub_4f8070:near
extern unk_858c84:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862cf0:byte
extern unk_8cbc54:byte
extern unk_8cbc8c:byte
extern unk_8cbc90:byte
extern unk_8cbd30:byte
extern unk_8cbd34:byte
extern unk_8cbd38:byte
public _ZN21CAEVehicleAudioEntity26ProcessPlayerVehicleEngineER14cVehicleParams
public loc_4fbb8a
public loc_4fbba1
public loc_4fbc03
public loc_4fbc1a
public loc_4fbc28
public loc_4fbc56
public loc_4fbc5f
public loc_4fbc7a
public loc_4fbc81
public loc_4fbcbd
public loc_4fbce7
public loc_4fbd00
public loc_4fbd09
public loc_4fbd24
public loc_4fbd30
public loc_4fbd3e
public loc_4fbd54
public loc_4fbd68
public loc_4fbd9c
public loc_4fbd9e
public loc_4fbdd0
public loc_4fbe4c
public loc_4fbe7e
public loc_4fbeaa
public loc_4fbeb9
public loc_4fbec8
public loc_4fbed3
public loc_4fbef1
public loc_4fbf1d
public loc_4fbf37
public loc_4fbff0
public loc_4fc003
public loc_4fc012
public loc_4fc026
public loc_4fc02d
public loc_4fc02f
public loc_4fc047
public loc_4fc054
public loc_4fc05b
public loc_4fc05f
public loc_4fc061
public loc_4fc067
public loc_4fc0ab
public loc_4fc0f0
public loc_4fc10b
public loc_4fc143
public loc_4fc177
public loc_4fc1ab
public loc_4fc1e6
public loc_4fc1f1
public loc_4fc20f
public loc_4fc24c
public loc_4fc27d
public loc_4fc323
public loc_4fc34f
public loc_4fc374
public loc_4fc397
public loc_4fc3a1
public loc_4fc3ad
public loc_4fc3bc
public loc_4fc3d4
public loc_4fc3d6
public loc_4fc3f2
public loc_4fc402
public loc_4fc40c
public loc_4fc413
public loc_4fc445
public loc_4fc471
public loc_4fc4a2
public loc_4fc4d3
public loc_4fc4e0
public loc_4fc4fe
public loc_4fc521
public loc_4fc53f
public loc_4fc54a
public loc_4fc557
public loc_4fc5c4
public loc_4fc631
public loc_4fc663
public loc_4fc675
public loc_4fc68f
public loc_4fc69d
public loc_4fc6af
public loc_4fc6f9
public loc_4fc72e
public loc_4fc750
public loc_4fc75e
public loc_4fc760
public loc_4fc76a
public loc_4fc775
public loc_4fc793
public loc_4fc7da
public loc_4fc88c
public loc_4fc8b4
public loc_4fc8d1
public loc_4fc8ec
public loc_4fc8f6
public loc_4fc8f8
public loc_4fc8fe
public loc_4fc918
public loc_4fc930
public loc_4fc96f
public loc_4fc997
public loc_4fc999
public loc_4fc9bc
public loc_4fc9d6
public loc_4fc9d8
public loc_4fc9e5
public loc_4fc9e7
public loc_4fc9f0
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity26ProcessPlayerVehicleEngineER14cVehicleParams:
push ecx
push esi
mov esi, ecx
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 010h]
mov dword ptr [esp + 010h], eax
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,0A1h,0Eh,00h,00h ; je 0x4fc9e7
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
fld dword ptr [edi + 01Ch]
mov edx, dword ptr [edi + 014h]
fabs
fst dword ptr [edi + 024h]
fld st(0)
fdiv dword ptr [edx + 058h]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4fbb8a
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4fbb8a
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_4fbba1
loc_4fbb8a:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4fbba1
fstp st(0)
fld dword ptr ds:[fOne]
loc_4fbba1:
mov ecx, dword ptr [edi + 010h]
fstp dword ptr [edi + 02Ch]
mov al, byte ptr [ecx + 04B4h]
mov byte ptr [edi + 038h], al
mov al, byte ptr [ecx + 0428h]
shr al, 5
push ebx
mov bl, byte ptr [edi + 038h]
and al, 1
mov byte ptr [edi + 039h], al
push ebp
movzx ebp, bl
lea eax, [ebp + ebp*2]
lea eax, [edx + eax*4]
fsub dword ptr [eax + 8]
fld dword ptr [eax]
fsub dword ptr [eax + 8]
fdivp st(1), st(0)
fld st(0)
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
je short loc_4fbc03
fld st(0)
fld qword ptr ds:[unk_859ef8]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4fbc03
fstp st(0)
fld qword ptr ds:[unk_859ef8]
jmp short loc_4fbc1a
loc_4fbc03:
fld st(0)
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_4fbc1a
fstp st(0)
fld qword ptr ds:[unk_85a310]
loc_4fbc1a:
test bl, bl
fstp dword ptr [edi + 03Ch]
jne short loc_4fbc28
mov dword ptr [edi + 03Ch], 0
loc_4fbc28:
fld dword ptr [edi + 01Ch]
mov eax, dword ptr [esp + 018h]
mov eax, dword ptr [eax + 04BCh]
fcomp dword ptr ds:[unk_862cf0]
mov dword ptr [edi + 040h], eax
movzx dx, byte ptr [edx + 04Ah]
mov word ptr [edi + 044h], dx
fnstsw ax
test ah, 5
jp short loc_4fbc56
mov dl, 1
mov byte ptr [esp + 018h], dl
jmp short loc_4fbc5f
loc_4fbc56:
mov byte ptr [esp + 018h], 0
mov dl, byte ptr [esp + 018h]
loc_4fbc5f:
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4fbc7a
fld dword ptr [ecx + 04Ch]
fdiv dword ptr [edi + 01Ch]
fstp dword ptr [edi + 028h]
jmp short loc_4fbc81
loc_4fbc7a:
mov dword ptr [edi + 028h], 0
loc_4fbc81:
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_4fbcbd
cmp eax, 9
db 0Fh,085h,054h,0Dh,00h,00h ; jne 0x4fc9e5
mov al, byte ptr [ecx + 0805h]
mov byte ptr [edi + 046h], al
mov al, byte ptr [ecx + 0806h]
mov byte ptr [edi + 047h], al
lea eax, [ecx + 0808h]
mov dword ptr [edi + 030h], eax
lea eax, [ecx + 080Ch]
mov dword ptr [edi + 048h], eax
mov eax, dword ptr [ecx + 07B8h]
jmp short loc_4fbce7
loc_4fbcbd:
mov al, byte ptr [ecx + 0961h]
mov byte ptr [edi + 046h], al
mov al, byte ptr [ecx + 0962h]
mov byte ptr [edi + 047h], al
lea eax, [ecx + 0964h]
mov dword ptr [edi + 030h], eax
lea eax, [ecx + 0968h]
mov dword ptr [edi + 048h], eax
mov eax, dword ptr [ecx + 08B0h]
loc_4fbce7:
mov dword ptr [edi + 034h], eax
mov al, byte ptr [esi + 0B0h]
test al, al
je short loc_4fbd09
cmp bl, 1
mov eax, ebp
jb short loc_4fbd00
mov eax, 1
loc_4fbd00:
mov byte ptr [edi + 038h], al
mov word ptr [edi + 044h], 1
loc_4fbd09:
movsx eax, byte ptr [esi + 0A9h]
mov ebx, 6
cmp eax, ebx
db 0Fh,087h,0C8h,0Ch,00h,00h ; ja 0x4fc9e5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4fc9f0]
dd offset loc_4fc9f0
loc_4fbd24:
test byte ptr [ecx + 0428h], 010h
jne short loc_4fbd54
xor edi, edi
nop
loc_4fbd30:
cmp di, 9
je short loc_4fbd3e
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
loc_4fbd3e:
inc edi
cmp di, 0Ch
jl short loc_4fbd30
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_4fbd54:
xor ebp, ebp
push ebp
push 067h
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov al, byte ptr [esp + 018h]
test al, al
je short loc_4fbdd0
loc_4fbd68:
mov cx, word ptr [edi + 020h]
cmp cx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc9bc
mov ecx, dword ptr [esi + 0110h]
cmp ecx, ebp
je short loc_4fbd9c
push ebp
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], ebp
loc_4fbd9c:
mov ecx, esi
loc_4fbd9e:
push 1
push edi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 1
push edi
mov ecx, esi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 1
mov ecx, esi
call near ptr sub_4f7a50
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 4
pop esi
pop ecx
ret 4
loc_4fbdd0:
cmp word ptr [edi + 020h], bp
mov ecx, esi
jle near ptr loc_4fbeb9
push edi
call near ptr sub_4f4f70
test al, al
jne short loc_4fbd68
push edi
mov ecx, esi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fbd68
push edi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc9bc
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fbeaa
movzx eax, byte ptr [edi + 038h]
cmp ax, word ptr [edi + 044h]
jge short loc_4fbe7e
fld dword ptr ds:[unk_8cbd34]
fadd dword ptr [edi + 034h]
fcomp dword ptr [edi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_4fbe7e
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_8cbd38]
fnstsw ax
test ah, 041h
jne short loc_4fbe7e
mov eax, dword ptr [edi + 010h]
or byte ptr [eax + 042Bh], 020h
loc_4fbe4c:
push 3
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 3
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 3
mov ecx, esi
call near ptr sub_4f7a50
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 5
pop esi
pop ecx
ret 4
loc_4fbe7e:
mov ecx, dword ptr [esi + 0110h]
cmp ecx, ebp
je near ptr loc_4fc8fe
push ebp
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], ebp
jmp near ptr loc_4fc8fe
loc_4fbeaa:
push 0C2C80000h
push 03F800000h
jmp near ptr loc_4fc9d6
loc_4fbeb9:
push 0C2C80000h
push 03F800000h
jmp near ptr loc_4fc9d8
loc_4fbec8:
test byte ptr [ecx + 0428h], 010h
jne short loc_4fbef1
xor edi, edi
loc_4fbed3:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fbed3
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_4fbef1:
test dl, dl
je short loc_4fbf37
mov ecx, dword ptr [esi + 0100h]
test ecx, ecx
je short loc_4fbf1d
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], 0
loc_4fbf1d:
mov dword ptr [esi + 0ACh], 0
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jmp near ptr loc_4fc54a
loc_4fbf37:
cmp word ptr [edi + 020h], 0
jle near ptr loc_4fc1ab
push edi
mov ecx, esi
call near ptr sub_4f4f70
test al, al
jne near ptr loc_4fc177
push edi
mov ecx, esi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc177
push edi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc143
mov ax, word ptr [edi + 020h]
cmp ax, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc143
fld dword ptr ds:[unk_8cbd30]
fadd dword ptr [edi + 034h]
fcomp dword ptr [edi + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_4fc0ab
movzx ecx, byte ptr [edi + 038h]
cmp cx, word ptr [edi + 044h]
jge near ptr loc_4fc0ab
mov edx, dword ptr [esi + 0D0h]
cmp edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jb near ptr loc_4fc0ab
call near ptr _ZN10CCullZones29DoExtraAirResistanceForPlayerEv
test al, al
jne near ptr loc_4fc0ab
xor ebx, ebx
mov dword ptr [esi + 0ACh], ebx
mov ecx, dword ptr [esi + 0100h]
cmp ecx, ebx
je short loc_4fbff0
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], ebx
loc_4fbff0:
mov al, byte ptr [esi + 0B0h]
test al, al
je short loc_4fc003
mov byte ptr [esi + 0AAh], 1
jmp short loc_4fc067
loc_4fc003:
mov al, byte ptr [edi + 038h]
cmp al, 1
movzx ecx, al
ja short loc_4fc012
mov ecx, 1
loc_4fc012:
movzx ebx, byte ptr [esi + 0AAh]
cmp ecx, ebx
jge short loc_4fc02d
cmp al, 1
jbe short loc_4fc026
movzx edx, al
jmp short loc_4fc02f
loc_4fc026:
mov edx, 1
jmp short loc_4fc02f
loc_4fc02d:
mov edx, ebx
loc_4fc02f:
mov ecx, dword ptr [edi + 014h]
movzx ecx, byte ptr [ecx + 04Ah]
dec ecx
cmp edx, ecx
jge short loc_4fc05f
cmp al, 1
movzx ecx, al
ja short loc_4fc047
mov ecx, 1
loc_4fc047:
cmp ecx, ebx
jge short loc_4fc05b
cmp al, 1
jbe short loc_4fc054
movzx eax, al
jmp short loc_4fc061
loc_4fc054:
mov eax, 1
jmp short loc_4fc061
loc_4fc05b:
mov eax, ebx
jmp short loc_4fc061
loc_4fc05f:
mov eax, ecx
loc_4fc061:
mov byte ptr [esi + 0AAh], al
loc_4fc067:
push 4
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 4
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 4
mov ecx, esi
call near ptr sub_4f7a50
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop ebp
pop ebx
add edx, 07D0h
pop edi
mov dword ptr [esi + 0D4h], edx
mov byte ptr [esi + 0A9h], 3
pop esi
pop ecx
ret 4
loc_4fc0ab:
fld dword ptr [edi + 034h]
fsub dword ptr ds:[unk_8cbc90]
fcomp dword ptr [edi + 01Ch]
fld dword ptr [esi + 0ACh]
fnstsw ax
test ah, 5
jp short loc_4fc0f0
movsx eax, word ptr ds:[unk_8cbc8c]
fadd dword ptr ds:[fOne]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fcom dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jnp short loc_4fc10b
fstp st(0)
fld dword ptr [esp + 018h]
jmp short loc_4fc10b
loc_4fc0f0:
fsub dword ptr ds:[unk_858c84]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_4fc10b
fstp st(0)
fld dword ptr ds:[fZero]
loc_4fc10b:
push 3
fstp dword ptr [esi + 0ACh]
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 3
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 3
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 5
pop esi
pop ecx
ret 4
loc_4fc143:
xor ebp, ebp
mov dword ptr [esi + 0ACh], ebp
mov ecx, dword ptr [esi + 0100h]
cmp ecx, ebp
je near ptr loc_4fc997
push ebp
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], ebp
jmp near ptr loc_4fc997
loc_4fc177:
xor ebp, ebp
mov dword ptr [esi + 0ACh], ebp
mov ecx, dword ptr [esi + 0100h]
cmp ecx, ebp
je near ptr loc_4fc53f
push ebp
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], ebp
jmp near ptr loc_4fc53f
loc_4fc1ab:
mov dword ptr [esi + 0ACh], 0
mov ecx, dword ptr [esi + 0100h]
test ecx, ecx
je near ptr loc_4fc997
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], 0
jmp near ptr loc_4fc997
loc_4fc1e6:
test byte ptr [ecx + 0428h], 010h
jne short loc_4fc20f
xor edi, edi
loc_4fc1f1:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fc1f1
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_4fc20f:
test dl, dl
je short loc_4fc27d
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc471
mov ecx, dword ptr [esi + 0F8h]
test ecx, ecx
je short loc_4fc24c
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], 0
loc_4fc24c:
mov ecx, dword ptr [esi + 0110h]
test ecx, ecx
je near ptr loc_4fbd9c
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], 0
jmp near ptr loc_4fbd9c
loc_4fc27d:
cmp word ptr [edi + 020h], 0
mov ecx, esi
jle near ptr loc_4fc4a2
push edi
call near ptr sub_4f4f70
test al, al
jne near ptr loc_4fc413
push edi
mov ecx, esi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc413
push edi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc471
mov ax, word ptr [edi + 020h]
cmp ax, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc471
movzx ecx, byte ptr [edi + 038h]
cmp cx, word ptr [edi + 044h]
jge short loc_4fc34f
fld dword ptr ds:[unk_8cbd34]
fadd dword ptr [edi + 034h]
fcomp dword ptr [edi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_4fc34f
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_8cbd38]
fnstsw ax
test ah, 041h
jne short loc_4fc34f
mov eax, dword ptr [edi + 010h]
or byte ptr [eax + 042Bh], 020h
mov ecx, dword ptr [esi + 0110h]
xor ebx, ebx
cmp ecx, ebx
je short loc_4fc323
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], ebx
loc_4fc323:
mov ecx, dword ptr [esi + 0F8h]
cmp ecx, ebx
je near ptr loc_4fbe4c
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], ebx
jmp near ptr loc_4fbe4c
loc_4fc34f:
mov ecx, dword ptr [esi + 0110h]
xor ebx, ebx
cmp ecx, ebx
je short loc_4fc374
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], ebx
loc_4fc374:
mov ecx, dword ptr [esi + 0F8h]
cmp ecx, ebx
je short loc_4fc397
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], ebx
loc_4fc397:
mov al, byte ptr [esi + 0B0h]
test al, al
je short loc_4fc3ad
loc_4fc3a1:
mov byte ptr [esi + 0AAh], 1
jmp near ptr loc_4fc8fe
loc_4fc3ad:
mov al, byte ptr [edi + 038h]
cmp al, 1
movzx ecx, al
ja short loc_4fc3bc
mov ecx, 1
loc_4fc3bc:
movzx ebx, byte ptr [esi + 0AAh]
cmp ecx, ebx
jge short loc_4fc3d4
cmp al, 1
jbe near ptr loc_4fc8ec
movzx edx, al
jmp short loc_4fc3d6
loc_4fc3d4:
mov edx, ebx
loc_4fc3d6:
mov ecx, dword ptr [edi + 014h]
movzx ecx, byte ptr [ecx + 04Ah]
dec ecx
cmp edx, ecx
jge near ptr loc_4fc8f6
cmp al, 1
movzx ecx, al
ja short loc_4fc3f2
mov ecx, 1
loc_4fc3f2:
cmp ecx, ebx
jge short loc_4fc40c
cmp al, 1
jbe short loc_4fc402
movzx eax, al
jmp near ptr loc_4fc8f8
loc_4fc402:
mov eax, 1
jmp near ptr loc_4fc8f8
loc_4fc40c:
mov eax, ebx
jmp near ptr loc_4fc8f8
loc_4fc413:
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle short loc_4fc471
mov ecx, dword ptr [esi + 0F8h]
xor ebx, ebx
cmp ecx, ebx
je short loc_4fc445
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], ebx
loc_4fc445:
mov ecx, dword ptr [esi + 0110h]
cmp ecx, ebx
je near ptr loc_4fbd9c
push ebx
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0110h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0110h], ebx
jmp near ptr loc_4fbd9c
loc_4fc471:
push 2
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 2
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 2
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
mov byte ptr [esi + 0A9h], bl
pop ebx
pop edi
pop esi
pop ecx
ret 4
loc_4fc4a2:
push 2
push edi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 2
push edi
mov ecx, esi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 2
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
mov byte ptr [esi + 0A9h], bl
pop ebx
pop edi
pop esi
pop ecx
ret 4
loc_4fc4d3:
test byte ptr [ecx + 0428h], 010h
jne short loc_4fc4fe
xor edi, edi
mov edi, edi
loc_4fc4e0:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fc4e0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_4fc4fe:
test dl, dl
mov ecx, esi
je short loc_4fc521
mov ax, word ptr [edi + 020h]
cmp ax, word ptr ds:[unk_8cbc54]
push 4
jle near ptr loc_4fc760
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
jmp near ptr loc_4fbd9c
loc_4fc521:
cmp word ptr [edi + 020h], 0
jle near ptr loc_4fc75e
push edi
call near ptr sub_4f4f70
test al, al
mov ecx, esi
je short loc_4fc557
push 4
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
loc_4fc53f:
mov cx, word ptr [edi + 020h]
cmp cx, word ptr ds:[unk_8cbc54]
loc_4fc54a:
mov ecx, esi
jle near ptr loc_4fc999
jmp near ptr loc_4fbd9e
loc_4fc557:
push edi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc750
push edi
mov ecx, esi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc750
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc750
movzx eax, byte ptr [edi + 038h]
cmp ax, word ptr [edi + 044h]
jge near ptr loc_4fc631
fld dword ptr ds:[unk_8cbd34]
fadd dword ptr [edi + 034h]
fcomp dword ptr [edi + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_4fc631
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_8cbd38]
fnstsw ax
test ah, 041h
je short loc_4fc5c4
call near ptr _ZN10CCullZones29DoExtraAirResistanceForPlayerEv
test al, al
je short loc_4fc631
loc_4fc5c4:
mov ecx, dword ptr [esi + 0D4h]
cmp ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jb short loc_4fc631
mov eax, dword ptr [edi + 010h]
mov bl, byte ptr [eax + 042Bh]
or bl, 020h
push 4
mov ecx, esi
mov byte ptr [eax + 042Bh], bl
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
push 3
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 3
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 3
mov ecx, esi
call near ptr sub_4f7a50
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
pop ebp
pop ebx
add edx, 07D0h
pop edi
mov dword ptr [esi + 0D0h], edx
mov byte ptr [esi + 0A9h], 5
pop esi
pop ecx
ret 4
loc_4fc631:
mov ecx, esi
call near ptr sub_4f5e50
test al, al
je near ptr loc_4fc6f9
movzx ecx, byte ptr [esi + 0AAh]
movsx eax, word ptr [edi + 044h]
add ecx, 2
cmp ecx, eax
jle short loc_4fc69d
movzx edx, byte ptr [edi + 038h]
cmp edx, eax
jge short loc_4fc663
call near ptr _ZN10CCullZones29DoExtraAirResistanceForPlayerEv
test al, al
je short loc_4fc69d
loc_4fc663:
movzx eax, byte ptr [esi + 0AAh]
inc eax
cmp eax, 5
jl short loc_4fc675
mov eax, 5
loc_4fc675:
mov byte ptr [esi + 0AAh], al
mov al, byte ptr [esi + 0B0h]
test al, al
jne short loc_4fc68f
mov eax, dword ptr [edi + 010h]
or byte ptr [eax + 042Bh], 020h
loc_4fc68f:
push 4
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
jmp near ptr loc_4fbe4c
loc_4fc69d:
movzx eax, byte ptr [esi + 0AAh]
inc eax
cmp eax, 5
jl short loc_4fc6af
mov eax, 5
loc_4fc6af:
mov byte ptr [esi + 0AAh], al
mov eax, dword ptr [edi + 010h]
mov dl, byte ptr [eax + 042Bh]
push 4
or dl, 020h
push edi
mov ecx, esi
mov byte ptr [eax + 042Bh], dl
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 4
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 4
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 3
pop esi
pop ecx
ret 4
loc_4fc6f9:
push 4
push edi
mov ecx, esi
call near ptr sub_4f8070
fstp dword ptr [esp + 010h]
push 4
push edi
mov ecx, esi
call near ptr sub_4f5d00
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esi + 0108h]
test eax, eax
jne short loc_4fc72e
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
push eax
push ecx
jmp near ptr loc_4fc918
loc_4fc72e:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
push 4
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 3
pop esi
pop ecx
ret 4
loc_4fc750:
push 4
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
jmp near ptr loc_4fc997
loc_4fc75e:
push 4
loc_4fc760:
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
jmp near ptr loc_4fc997
loc_4fc76a:
test byte ptr [ecx + 0428h], 010h
jne short loc_4fc793
xor edi, edi
loc_4fc775:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fc775
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_4fc793:
test dl, dl
je short loc_4fc7da
mov cx, word ptr [edi + 020h]
cmp cx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc96f
push 1
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 1
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 1
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 4
pop esi
pop ecx
ret 4
loc_4fc7da:
cmp word ptr [edi + 020h], 0
jle near ptr loc_4fc96f
push edi
mov ecx, esi
call near ptr sub_4f4f70
test al, al
jne near ptr loc_4fc930
push edi
mov ecx, esi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc930
push edi
call near ptr sub_4f4ff0
test al, al
jne near ptr loc_4fc96f
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle near ptr loc_4fc96f
movzx eax, byte ptr [edi + 038h]
cmp ax, word ptr [edi + 044h]
jge short loc_4fc88c
fld dword ptr ds:[unk_8cbd34]
fadd dword ptr [edi + 034h]
fcomp dword ptr [edi + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_4fc88c
fld dword ptr [edi + 028h]
fcomp dword ptr ds:[unk_8cbd38]
fnstsw ax
test ah, 041h
jne short loc_4fc88c
mov eax, dword ptr [edi + 010h]
or byte ptr [eax + 042Bh], 020h
mov ecx, dword ptr [esi + 0F0h]
test ecx, ecx
je near ptr loc_4fbe4c
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F0h], 0
jmp near ptr loc_4fbe4c
loc_4fc88c:
mov ecx, dword ptr [esi + 0F0h]
test ecx, ecx
je short loc_4fc8b4
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F0h], 0
loc_4fc8b4:
mov al, byte ptr [esi + 0B0h]
test al, al
jne near ptr loc_4fc3a1
mov al, byte ptr [edi + 038h]
cmp al, 1
movzx ecx, al
ja short loc_4fc8d1
mov ecx, 1
loc_4fc8d1:
movzx ebx, byte ptr [esi + 0AAh]
cmp ecx, ebx
jge near ptr loc_4fc3d4
cmp al, 1
jbe short loc_4fc8ec
movzx edx, al
jmp near ptr loc_4fc3d6
loc_4fc8ec:
mov edx, 1
jmp near ptr loc_4fc3d6
loc_4fc8f6:
mov eax, ecx
loc_4fc8f8:
mov byte ptr [esi + 0AAh], al
loc_4fc8fe:
push 4
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 4
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
loc_4fc918:
mov ecx, esi
push 4
call near ptr sub_4f7a50
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 3
pop esi
pop ecx
ret 4
loc_4fc930:
mov dx, word ptr [edi + 020h]
cmp dx, word ptr ds:[unk_8cbc54]
jle short loc_4fc96f
push 1
push edi
mov ecx, esi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 1
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
push 1
mov ecx, esi
call near ptr sub_4f56d0
pop ebp
pop ebx
pop edi
mov byte ptr [esi + 0A9h], 4
pop esi
pop ecx
ret 4
loc_4fc96f:
mov ecx, dword ptr [esi + 0F0h]
test ecx, ecx
je short loc_4fc997
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F0h], 0
loc_4fc997:
mov ecx, esi
loc_4fc999:
push 5
push edi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 5
mov ecx, esi
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
mov ecx, esi
push 5
call near ptr sub_4f7a50
loc_4fc9bc:
push 2
mov ecx, esi
push edi
call near ptr sub_4f5d00
push ecx
fstp dword ptr [esp]
push 2
push edi
call near ptr sub_4f8070
push ecx
fstp dword ptr [esp]
loc_4fc9d6:
mov ecx, esi
loc_4fc9d8:
push 2
call near ptr sub_4f7a50
mov byte ptr [esi + 0A9h], bl
loc_4fc9e5:
pop ebp
pop ebx
loc_4fc9e7:
pop edi
pop esi
pop ecx
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4fc9f0:
dd offset loc_4fbd24
dd offset loc_4fc9e5
dd offset loc_4fc9e5
dd offset loc_4fc4d3
dd offset loc_4fc76a
dd offset loc_4fbec8
dd offset loc_4fc1e6
nop
nop
nop
nop
.text ends
end
