.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern StationDist:byte
extern unk_858628:byte
public _ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi
public loc_6f5f02
public loc_6f5f1c
public loc_6f5f21
public loc_6f5f23
public loc_6f5f31
public loc_6f5f52
public loc_6f5f53
public loc_6f5f5a
public loc_6f5f61
.text segment byte public use32 'CODE'
_ZN6CTrain34FindNextStationPositionInDirectionEbfPfPi:
xor ecx, ecx
loc_6f5f02:
fld dword ptr [ecx*4 + StationDist]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
je short loc_6f5f1c
inc ecx
cmp ecx, 6
jl short loc_6f5f02
jmp short loc_6f5f21
loc_6f5f1c:
cmp ecx, 6
jl short loc_6f5f23
loc_6f5f21:
xor ecx, ecx
loc_6f5f23:
mov dl, byte ptr [esp + 4]
test dl, dl
jne short loc_6f5f31
dec ecx
jns short loc_6f5f31
add ecx, 6
loc_6f5f31:
fld dword ptr [esp + 8]
fsub dword ptr [ecx*4 + StationDist]
fabs
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_6f5f61
test dl, dl
je short loc_6f5f52
inc ecx
jmp short loc_6f5f53
loc_6f5f52:
dec ecx
loc_6f5f53:
test ecx, ecx
jge short loc_6f5f5a
add ecx, 6
loc_6f5f5a:
cmp ecx, 6
jl short loc_6f5f61
xor ecx, ecx
loc_6f5f61:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [ecx*4 + StationDist]
mov dword ptr [edx], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
