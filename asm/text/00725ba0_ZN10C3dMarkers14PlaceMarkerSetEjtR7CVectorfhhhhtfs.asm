.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb:near
extern __ftol2:near
extern unk_859040:byte
public _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
.text segment byte public use32 'CODE'
_ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs:
movzx edx, byte ptr [esp + 020h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
push 0
push 0
push 0
mov dword ptr [esp + 02Ch], edx
push 0
push 1
fild dword ptr [esp + 034h]
push eax
push ecx
fmul dword ptr ds:[unk_859040]
call near ptr __ftol2
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push ecx
push edx
push eax
call near ptr _ZN10C3dMarkers11PlaceMarkerEjtR7CVectorfhhhhtfsfffb
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
