.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEStreamThread16GetActiveTrackIDEv:near
extern _ZN15CAEStreamThread16GetTrackPlayTimeEv:near
extern _ZdlPv:near
extern sub_4e0a70:near
public _ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo
public loc_4d8fd6
public loc_4d9023
public loc_4d9054
public loc_4d9068
public loc_4d9088
public loc_4d90a4
public loc_4d90c1
public loc_4d90dd
public loc_4d90f9
public loc_4d9115
public loc_4d9131
public loc_4d914d
public loc_4d9169
public loc_4d9185
public loc_4d91a1
public loc_4d91c6
public loc_4d91ef
public loc_4d9216
public loc_4d923d
public loc_4d9264
public loc_4d928b
public loc_4d92b2
public loc_4d92d9
public loc_4d9300
public loc_4d9327
public loc_4d9332
public loc_4d9356
public loc_4d9373
public loc_4d938f
public loc_4d93ab
public loc_4d93c7
public loc_4d93e3
public loc_4d93ff
public loc_4d941b
public loc_4d9437
public loc_4d9455
public loc_4d946f
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo:
push ecx
push esi
mov esi, ecx
push edi
lea edi, [esi + 0E14h]
mov ecx, edi
call near ptr _ZN15CAEStreamThread16GetActiveTrackIDEv
cmp eax, -1
jne short loc_4d8fd6
lea edi, [esi + 0F64h]
mov dword ptr [esi + 01004h], 0
mov ecx, 028h
xor eax, eax
rep stosd
pop edi
pop esi
pop ecx
ret 4
loc_4d8fd6:
push ebx
push ebp
mov ecx, edi
call near ptr _ZN15CAEStreamThread16GetActiveTrackIDEv
mov ecx, dword ptr [esi + 0D9Ch]
push eax
call near ptr sub_4e0a70
mov ecx, edi
mov ebx, eax
call near ptr _ZN15CAEStreamThread16GetTrackPlayTimeEv
mov edx, eax
xor ebp, ebp
cmp edx, ebp
jl near ptr loc_4d9455
cmp dword ptr [ebx], ebp
jl near ptr loc_4d9455
mov eax, dword ptr [esi + 0100Ch]
cmp eax, ebp
mov dword ptr [esp + 010h], eax
jl short loc_4d9023
add edx, -032h
xor eax, eax
cmp edx, ebp
setl al
dec eax
and edx, eax
loc_4d9023:
xor eax, eax
mov dword ptr [esi + 01004h], 1
mov dword ptr [esi + 01008h], ebp
mov dword ptr [esi + 0100Ch], 0FFFFFFFFh
mov ecx, 028h
lea edi, [esi + 0F64h]
rep stosd
cmp dword ptr [ebx], edx
jge short loc_4d9068
mov ecx, ebx
mov eax, ebx
loc_4d9054:
mov edi, dword ptr [ecx + 4]
test edi, edi
jle short loc_4d9068
mov edi, dword ptr [eax + 8]
add eax, 8
inc ebp
cmp edi, edx
mov ecx, eax
jl short loc_4d9054
loc_4d9068:
mov eax, dword ptr [ebx + ebp*8 + 4]
test eax, eax
jle near ptr loc_4d9332
cmp ebp, dword ptr [esp + 010h]
je short loc_4d9088
test ebp, ebp
jle short loc_4d9088
mov ecx, dword ptr [ebx + ebp*8 - 4]
mov dword ptr [esi + 01008h], ecx
loc_4d9088:
lea eax, [ebp - 1]
test eax, eax
jl short loc_4d90a4
mov ecx, dword ptr [ebx + eax*8]
sub ecx, edx
mov dword ptr [esi + 0FACh], ecx
mov ecx, dword ptr [ebx + eax*8 + 4]
mov dword ptr [esi + 0FB0h], ecx
loc_4d90a4:
lea ecx, [eax - 1]
test ecx, ecx
jl short loc_4d90c1
mov ecx, dword ptr [ebx + eax*8 - 8]
sub ecx, edx
mov dword ptr [esi + 0FA4h], ecx
mov ecx, dword ptr [ebx + eax*8 - 4]
mov dword ptr [esi + 0FA8h], ecx
loc_4d90c1:
lea ecx, [eax - 2]
test ecx, ecx
jl short loc_4d90dd
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F9Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 0Ch]
mov dword ptr [esi + 0FA0h], ecx
loc_4d90dd:
lea ecx, [eax - 3]
test ecx, ecx
jl short loc_4d90f9
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F94h], ecx
mov ecx, dword ptr [ebx + eax*8 - 014h]
mov dword ptr [esi + 0F98h], ecx
loc_4d90f9:
lea ecx, [eax - 4]
test ecx, ecx
jl short loc_4d9115
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F8Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 01Ch]
mov dword ptr [esi + 0F90h], ecx
loc_4d9115:
lea ecx, [eax - 5]
test ecx, ecx
jl short loc_4d9131
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F84h], ecx
mov ecx, dword ptr [ebx + eax*8 - 024h]
mov dword ptr [esi + 0F88h], ecx
loc_4d9131:
lea ecx, [eax - 6]
test ecx, ecx
jl short loc_4d914d
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F7Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 02Ch]
mov dword ptr [esi + 0F80h], ecx
loc_4d914d:
lea ecx, [eax - 7]
test ecx, ecx
jl short loc_4d9169
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F74h], ecx
mov ecx, dword ptr [ebx + eax*8 - 034h]
mov dword ptr [esi + 0F78h], ecx
loc_4d9169:
lea ecx, [eax - 8]
test ecx, ecx
jl short loc_4d9185
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F6Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 03Ch]
mov dword ptr [esi + 0F70h], ecx
loc_4d9185:
lea ecx, [eax - 9]
test ecx, ecx
jl short loc_4d91a1
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F64h], ecx
mov eax, dword ptr [ebx + eax*8 - 044h]
mov dword ptr [esi + 0F68h], eax
loc_4d91a1:
cmp ebp, 03E8h
jge short loc_4d91c6
mov eax, dword ptr [ebx + ebp*8 + 4]
test eax, eax
jle short loc_4d91c6
mov ecx, dword ptr [ebx + ebp*8]
sub ecx, edx
mov dword ptr [esi + 0FB4h], ecx
mov eax, dword ptr [ebx + ebp*8 + 4]
mov dword ptr [esi + 0FB8h], eax
loc_4d91c6:
lea ecx, [ebp + 1]
cmp ecx, 03E8h
jge short loc_4d91ef
mov eax, dword ptr [ebx + ebp*8 + 0Ch]
test eax, eax
jle short loc_4d91ef
mov eax, dword ptr [ebx + ebp*8 + 8]
sub eax, edx
mov dword ptr [esi + 0FBCh], eax
mov ecx, dword ptr [ebx + ebp*8 + 0Ch]
mov dword ptr [esi + 0FC0h], ecx
loc_4d91ef:
lea eax, [ebp + 2]
cmp eax, 03E8h
jge short loc_4d9216
mov ecx, dword ptr [ebx + ebp*8 + 014h]
test ecx, ecx
jle short loc_4d9216
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FC4h], eax
mov ecx, dword ptr [ebx + ebp*8 + 014h]
mov dword ptr [esi + 0FC8h], ecx
loc_4d9216:
lea eax, [ebp + 3]
cmp eax, 03E8h
jge short loc_4d923d
mov ecx, dword ptr [ebx + ebp*8 + 01Ch]
test ecx, ecx
jle short loc_4d923d
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FCCh], eax
mov ecx, dword ptr [ebx + ebp*8 + 01Ch]
mov dword ptr [esi + 0FD0h], ecx
loc_4d923d:
lea eax, [ebp + 4]
cmp eax, 03E8h
jge short loc_4d9264
mov ecx, dword ptr [ebx + ebp*8 + 024h]
test ecx, ecx
jle short loc_4d9264
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FD4h], eax
mov ecx, dword ptr [ebx + ebp*8 + 024h]
mov dword ptr [esi + 0FD8h], ecx
loc_4d9264:
lea eax, [ebp + 5]
cmp eax, 03E8h
jge short loc_4d928b
mov ecx, dword ptr [ebx + ebp*8 + 02Ch]
test ecx, ecx
jle short loc_4d928b
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FDCh], eax
mov ecx, dword ptr [ebx + ebp*8 + 02Ch]
mov dword ptr [esi + 0FE0h], ecx
loc_4d928b:
lea eax, [ebp + 6]
cmp eax, 03E8h
jge short loc_4d92b2
mov ecx, dword ptr [ebx + ebp*8 + 034h]
test ecx, ecx
jle short loc_4d92b2
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FE4h], eax
mov ecx, dword ptr [ebx + ebp*8 + 034h]
mov dword ptr [esi + 0FE8h], ecx
loc_4d92b2:
lea eax, [ebp + 7]
cmp eax, 03E8h
jge short loc_4d92d9
mov ecx, dword ptr [ebx + ebp*8 + 03Ch]
test ecx, ecx
jle short loc_4d92d9
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FECh], eax
mov ecx, dword ptr [ebx + ebp*8 + 03Ch]
mov dword ptr [esi + 0FF0h], ecx
loc_4d92d9:
lea eax, [ebp + 8]
cmp eax, 03E8h
jge short loc_4d9300
mov ecx, dword ptr [ebx + ebp*8 + 044h]
test ecx, ecx
jle short loc_4d9300
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FF4h], eax
mov ecx, dword ptr [ebx + ebp*8 + 044h]
mov dword ptr [esi + 0FF8h], ecx
loc_4d9300:
lea eax, [ebp + 9]
cmp eax, 03E8h
jge short loc_4d9327
mov ecx, dword ptr [ebx + ebp*8 + 04Ch]
test ecx, ecx
jle short loc_4d9327
mov eax, dword ptr [ebx + eax*8]
sub eax, edx
mov dword ptr [esi + 0FFCh], eax
mov ecx, dword ptr [ebx + ebp*8 + 04Ch]
mov dword ptr [esi + 01000h], ecx
loc_4d9327:
mov dword ptr [esi + 0100Ch], ebp
jmp near ptr loc_4d946f
loc_4d9332:
test ebp, ebp
jle near ptr loc_4d946f
lea eax, [ebp - 1]
test eax, eax
jl short loc_4d9356
mov ecx, dword ptr [ebx + eax*8]
sub ecx, edx
mov dword ptr [esi + 0FACh], ecx
mov ecx, dword ptr [ebx + eax*8 + 4]
mov dword ptr [esi + 0FB0h], ecx
loc_4d9356:
lea ecx, [eax - 1]
test ecx, ecx
jl short loc_4d9373
mov ecx, dword ptr [ebx + eax*8 - 8]
sub ecx, edx
mov dword ptr [esi + 0FA4h], ecx
mov ecx, dword ptr [ebx + eax*8 - 4]
mov dword ptr [esi + 0FA8h], ecx
loc_4d9373:
lea ecx, [eax - 2]
test ecx, ecx
jl short loc_4d938f
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F9Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 0Ch]
mov dword ptr [esi + 0FA0h], ecx
loc_4d938f:
lea ecx, [eax - 3]
test ecx, ecx
jl short loc_4d93ab
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F94h], ecx
mov ecx, dword ptr [ebx + eax*8 - 014h]
mov dword ptr [esi + 0F98h], ecx
loc_4d93ab:
lea ecx, [eax - 4]
test ecx, ecx
jl short loc_4d93c7
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F8Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 01Ch]
mov dword ptr [esi + 0F90h], ecx
loc_4d93c7:
lea ecx, [eax - 5]
test ecx, ecx
jl short loc_4d93e3
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F84h], ecx
mov ecx, dword ptr [ebx + eax*8 - 024h]
mov dword ptr [esi + 0F88h], ecx
loc_4d93e3:
lea ecx, [eax - 6]
test ecx, ecx
jl short loc_4d93ff
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F7Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 02Ch]
mov dword ptr [esi + 0F80h], ecx
loc_4d93ff:
lea ecx, [eax - 7]
test ecx, ecx
jl short loc_4d941b
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F74h], ecx
mov ecx, dword ptr [ebx + eax*8 - 034h]
mov dword ptr [esi + 0F78h], ecx
loc_4d941b:
lea ecx, [eax - 8]
test ecx, ecx
jl short loc_4d9437
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F6Ch], ecx
mov ecx, dword ptr [ebx + eax*8 - 03Ch]
mov dword ptr [esi + 0F70h], ecx
loc_4d9437:
lea ecx, [eax - 9]
test ecx, ecx
jl short loc_4d946f
mov ecx, dword ptr [ebx + ecx*8]
sub ecx, edx
mov dword ptr [esi + 0F64h], ecx
mov edx, dword ptr [ebx + eax*8 - 044h]
mov dword ptr [esi + 0F68h], edx
jmp short loc_4d946f
loc_4d9455:
cmp edx, -7
je short loc_4d946f
mov ecx, 028h
xor eax, eax
lea edi, [esi + 0F64h]
mov dword ptr [esi + 01004h], ebp
rep stosd
loc_4d946f:
mov edi, dword ptr [esp + 018h]
add esi, 0F64h
mov ecx, 02Bh
push ebx
rep movsd
call near ptr _ZdlPv
add esp, 4
pop ebp
pop ebx
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
