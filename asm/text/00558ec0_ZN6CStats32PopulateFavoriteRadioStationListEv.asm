.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine26GetRadioStationListenTimesEv:near
extern _ZN6CStats24FavoriteRadioStationListE:byte
extern unk_b78e5c:byte
extern unk_b78e60:byte
extern unk_b78e64:byte
extern unk_b78e68:byte
extern unk_b78e94:byte
public _ZN6CStats32PopulateFavoriteRadioStationListEv
public loc_558f07
public loc_558f13
public loc_558f1e
public loc_558f29
public loc_558f35
public loc_558f45
public loc_558f55
public loc_558f65
.text segment byte public use32 'CODE'
_ZN6CStats32PopulateFavoriteRadioStationListEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov ecx, offset AudioEngine
mov bl, 1
call near ptr _ZN12CAudioEngine26GetRadioStationListenTimesEv
mov ebp, offset unk_b78e60
sub ebp, eax
mov dword ptr [esp + 010h], ebp
mov ebp, offset unk_b78e64
sub ebp, eax
mov edx, offset unk_b78e5c
mov dword ptr [esp + 014h], ebp
mov esi, offset _ZN6CStats24FavoriteRadioStationListE
mov edi, edx
mov ebp, offset unk_b78e68
sub esi, eax
sub edi, eax
sub ebp, eax
lea ecx, [eax + 8]
mov dword ptr [esp + 018h], ebp
loc_558f07:
mov eax, dword ptr [ecx - 8]
test eax, eax
mov dword ptr [edx - 4], eax
je short loc_558f13
xor bl, bl
loc_558f13:
mov eax, dword ptr [ecx - 4]
test eax, eax
mov dword ptr [edx], eax
je short loc_558f1e
xor bl, bl
loc_558f1e:
mov eax, dword ptr [ecx]
test eax, eax
mov dword ptr [esi + ecx*1], eax
je short loc_558f29
xor bl, bl
loc_558f29:
mov eax, dword ptr [ecx + 4]
test eax, eax
mov dword ptr [edi + ecx*1], eax
je short loc_558f35
xor bl, bl
loc_558f35:
mov eax, dword ptr [ecx + 8]
test eax, eax
mov ebp, dword ptr [esp + 010h]
mov dword ptr [ecx + ebp*1], eax
je short loc_558f45
xor bl, bl
loc_558f45:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ecx + ebp*1], eax
je short loc_558f55
xor bl, bl
loc_558f55:
mov eax, dword ptr [ecx + 010h]
test eax, eax
mov ebp, dword ptr [esp + 018h]
mov dword ptr [ecx + ebp*1], eax
je short loc_558f65
xor bl, bl
loc_558f65:
add edx, 01Ch
add ecx, 01Ch
cmp edx, offset unk_b78e94
jl short loc_558f07
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
