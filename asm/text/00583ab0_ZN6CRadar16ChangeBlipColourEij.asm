.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar13ms_RadarTraceE:byte
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar16ChangeBlipColourEij
public loc_583aea
.text segment byte public use32 'CODE'
_ZN6CRadar16ChangeBlipColourEij:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_583aea
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_583aea
test byte ptr [edx + unk_ba8715], 2
je short loc_583aea
cmp eax, -1
je short loc_583aea
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + _ZN6CRadar13ms_RadarTraceE], eax
loc_583aea:
ret
db 090h,090h,090h,090h,090h
.text ends
end
