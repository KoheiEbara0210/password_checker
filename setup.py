# SPDX-FileCopyrightText: 2026 Kohei Ebara
# SPDX-License-Identifier: BSD-3-Clause

from setuptools import find_packages, setup

package_name = 'password_checker'

setup(
    name=package_name,
    version='0.0.1',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='Kohei Ebara',
    maintainer_email='your_email@example.com',
    description='A ROS 2 package to check password strength and provide improvement advice.',
    license='BSD-3-Clause',
    entry_points={
        'console_scripts': [
            'strength_checker = password_checker.strength_checker:main',
        ],
    },
)
