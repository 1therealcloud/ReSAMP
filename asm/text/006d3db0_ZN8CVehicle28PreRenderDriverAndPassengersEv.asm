.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed18PreRenderAfterTestEv:near
public _ZN8CVehicle28PreRenderDriverAndPassengersEv
public loc_6d3dcc
public loc_6d3dd7
public loc_6d3deb
.text segment byte public use32 'CODE'
_ZN8CVehicle28PreRenderDriverAndPassengersEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
push edi
je short loc_6d3dcc
cmp dword ptr [ecx + 0530h], 032h
jne short loc_6d3dcc
call near ptr _ZN4CPed18PreRenderAfterTestEv
loc_6d3dcc:
add esi, 0464h
mov edi, 8
loc_6d3dd7:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6d3deb
cmp dword ptr [ecx + 0530h], 032h
jne short loc_6d3deb
call near ptr _ZN4CPed18PreRenderAfterTestEv
loc_6d3deb:
add esi, 4
dec edi
jne short loc_6d3dd7
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
