.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfoC2Ev:near
extern _ZN17CVehicleModelInfoD2Ev:near
extern __vector_constructor:near
public ModelCarsData__constructor
.text segment byte public use32 'CODE'
ModelCarsData__constructor:
push esi
push offset _ZN17CVehicleModelInfoD2Ev
push offset _ZN17CVehicleModelInfoC2Ev
push 0D4h
mov esi, ecx
push 0308h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov dword ptr [esi], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
